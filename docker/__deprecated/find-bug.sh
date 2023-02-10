#!/bin/bash

set -e

round=$1

if [[ -z "$round" ]]
then
    echo "set \$1 as the round number !"
    exit 1
fi


docker run -m 10gb --shm-size=5gb --cpus=3 -itd --name sqlmix_sqlite-$round sqlsim_sqlite
docker run -m 10gb --shm-size=5gb --cpus=3 -itd --name sqlmix_mariadb-$round sqlsim_mariadb
docker run -m 10gb --shm-size=5gb --cpus=3 -itd --name sqlmix_duckdb-$round sqlsim_duckdb
docker run -m 10gb --shm-size=5gb --cpus=3 -itd --name sqlmix_postgres-$round sqlsim_postgres


docker exec -it sqlmix_sqlite-$round bash -c "
tmux new-session -t fuzz -d;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz.sh' C-m;"

docker exec -it sqlmix_mariadb-$round bash -c "
tmux new-session -t fuzz -d;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz.sh' C-m;"

docker exec -it sqlmix_duckdb-$round bash -c "
tmux new-session -t fuzz -d;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz.sh' C-m;"

docker exec -it sqlmix_postgres-$round bash -c "
tmux new-session -t fuzz -d;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz.sh' C-m;"
