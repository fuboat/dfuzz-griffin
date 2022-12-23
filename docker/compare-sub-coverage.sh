#!/bin/bash

set -e

round=$1

if [[ -z "$round" ]]
then
    echo "set \$1 as the round number !"
    exit 1
fi


docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_sqlite-coverage-$round sqlsim_sqlite
docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_mariadb-coverage-$round sqlsim_mariadb
docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_duckdb-coverage-$round sqlsim_duckdb
docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_postgres-coverage-$round sqlsim_postgres

docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_sqlite-coverage-sub-$round sqlsim_sqlite
docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_mariadb-coverage-sub-$round sqlsim_mariadb
docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_duckdb-coverage-sub-$round sqlsim_duckdb
docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_postgres-coverage-sub-$round sqlsim_postgres


docker exec -it sqlmix_sqlite-coverage-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz.sh' C-m;"

docker exec -it sqlmix_mariadb-coverage-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz.sh' C-m;"

docker exec -it sqlmix_duckdb-coverage-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz.sh' C-m;"

docker exec -it sqlmix_postgres-coverage-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz.sh' C-m;"

docker exec -it sqlmix_sqlite-coverage-sub-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz_reorder_only.sh' C-m;"

docker exec -it sqlmix_mariadb-coverage-sub-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz_reorder_only.sh' C-m;"

docker exec -it sqlmix_duckdb-coverage-sub-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz_reorder_only.sh' C-m;"

docker exec -it sqlmix_postgres-coverage-sub-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz_reorder_only.sh' C-m;"
