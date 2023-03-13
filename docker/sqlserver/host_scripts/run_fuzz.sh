#!/bin/bash

prepare_docker() {
    export ODBCINI="$ini_file_path"

    test -e "$ODBC_INI_TEMPLATE" || {
        echo "$ODBC_INI_TEMPLATE not exist. Exit."
        exit 1
    }
    echo "$ini_content"

    cat <<<"$ini_content" >"$ini_file_path"

    ## start docker container

    docker run --cap-add=SYS_PTRACE --cpus=20 -m 60G -d --name "${sqlserver_for_fuzzer_container_name}" -e 'ACCEPT_EULA=Y' -e 'MSSQL_SA_PASSWORD=<YourStrong!Passw0rd>' -p "$fuzzer_port":1433 mcr.microsoft.com/mssql/server:2019-CU15-ubuntu-20.04
    docker run --cap-add=SYS_PTRACE --cpus=20 -m 60G -d --name "${sqlserver_for_mutator_container_name}" -e 'ACCEPT_EULA=Y' -e 'MSSQL_SA_PASSWORD=<YourStrong!Passw0rd>' -p "$mutator_port":1433 mcr.microsoft.com/mssql/server:2019-CU15-ubuntu-20.04

    while ! isql sqlserver SA "<YourStrong!Passw0rd>" </dev/null; do
        echo "Wait the docker container for fuzzer..."
        sleep 1
    done
    while ! isql sqlserver2 SA "<YourStrong!Passw0rd>" </dev/null; do
        echo "Wait the docker container for mutator..."
        sleep 1
    done

    echo "docker container start successfully."

    # calc pidof the sqlserver process to fuzz.
    docker_pid=$(docker inspect --format "{{.State.Pid}}" "$sqlserver_for_fuzzer_container_name")
    sqlservr_pid=$(pstree -p "$docker_pid" -T | grep -o 'sqlservr(.*).*sqlservr(.*)' | grep -o 'sqlservr([0-9]*)$' | grep -o '[0-9]*')

    echo "docker pid: $docker_pid"
    echo "sqlserver pid in host: $sqlservr_pid"
}

prepare_afl_shm() {

    controller_tmux_name=controller_on_shm_"$fuzzer_port"_"$mutator_port"

    tmux kill-session -t "$controller_tmux_name" || true
    tmux new-session -s "$controller_tmux_name" -d
    tmux send-keys -t "$controller_tmux_name":0 '../common/bld_griffin/extensions/controller_on_shm 1200000' C-m C-m
    sleep 0.5
    shmid=$(tmux capture-pane -t "$controller_tmux_name" -pS - | grep -o 'shm id =.*$' | grep -o '[0-9]*')

    test -n "$shmid" || {
        echo "Get shmid from tmux $controller_tmux_name failed."
        exit 1
    }

    echo "prepare afl shm: shmid=$shmid"

    export __AFL_SHM_ID=$shmid
    export AFL_MAP_SIZE=1200000
}

prepare_dbg_inst() {
    test -n "$sqlservr_pid" || {
        echo "Get sqlservr_pid failed."
        exit 1
    }

    dbg_inst_tmux_name=dbg_inst_"$fuzzer_port"_"$mutator_port"

    tmux kill-session -t "$dbg_inst_tmux_name" || true
    tmux new-session -s "$dbg_inst_tmux_name" -d
    tmux send-keys -t "$dbg_inst_tmux_name":0 \
        "export AFL_MAP_SIZE=$AFL_MAP_SIZE" C-m \
        "export __AFL_SHM_ID=$__AFL_SHM_ID" C-m
    tmux send-keys -t "$dbg_inst_tmux_name":0 "/mnt/jingzhou_workspace/dbgInstrumentation/build/dbg_inst_enum_mode $sqlservr_pid" C-m

    while true; do
        if tmux capture-pane -t "$dbg_inst_tmux_name":0 -pS - | tail -2 | grep "visited pc"; then break; fi
        echo "Waiting dbgInst finish inst ..."
        sleep 1
    done
}

go_afl_fuzz() {
    aflpp_tmux_name=aflpp_"$fuzzer_port"_"$mutator_port"

    tmux kill-session -t "$aflpp_tmux_name" || true
    tmux new-session -s "$aflpp_tmux_name" -d
    tmux send-keys -t "$aflpp_tmux_name":0 \
        "export ODBCINI=$ODBCINI" C-m \
        "export SQLSIM_SHMID_VALUE=$__AFL_SHM_ID" C-m
    tmux send-keys -t "$aflpp_tmux_name":0 "./host_scripts/__run_fuzz_example.sh $seed_dir $fuzz_out_dir" C-m
}

main() {
    ## these var ok.
    # fuzzer_port
    # mutator_port
    # seed_dir
    # fuzz_out_dir

    set -e

    ODBC_INI_TEMPLATE="configs/odbc.template.ini"
    ini_content=$(sed "s/{{fuzzerPort}}/$fuzzer_port/" <"$ODBC_INI_TEMPLATE" | sed "s/{{mutatorPort}}/$mutator_port/")
    ini_file_path=/tmp/odbc_"$fuzzer_port"_"$mutator_port".ini
    sqlserver_for_fuzzer_container_name=sqlserver_container_${fuzzer_port}
    sqlserver_for_mutator_container_name=sqlserver_container_${mutator_port}

    prepare_docker
    prepare_afl_shm
    prepare_dbg_inst
    go_afl_fuzz
}

usage() {
    echo "Usage: $(basename "$0") --fuzzer_port x --mutator_port y --seed_dir z --fuzz_out_dir w"
}

SCRIPT_DIR=$(dirname -- "$(readlink -f -- "$0")")

cd "$SCRIPT_DIR" || exit 1
cd .. || exit 1

fuzzer_port=""
mutator_port=""
seed_dir=""
fuzz_out_dir=""

options=$(getopt -o "" --long fuzzer_port:,mutator_port:,seed_dir:,fuzz_out_dir: -- "$@")
eval set -- "$options"

while true; do
    case "$1" in
    --fuzzer_port)
        fuzzer_port="$2"
        shift 2
        ;;
    --mutator_port)
        mutator_port="$2"
        shift 2
        ;;
    --seed_dir)
        seed_dir="$2"
        shift 2
        ;;
    --fuzz_out_dir)
        fuzz_out_dir="$2"
        shift 2
        ;;
    --)
        shift
        break
        ;;
    *)
        echo "Unknown option: $1"
        usage
        exit 1
        ;;
    esac
done

if [[ -z $fuzzer_port || -z $mutator_port || -z $seed_dir || -z "$fuzz_out_dir" ]]; then
    usage
    exit 1
fi

main
