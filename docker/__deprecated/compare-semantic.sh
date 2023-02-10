#!/bin/bash

set -e

round=$1

if [[ -z "$round" ]]
then
    echo "set \$1 as the round number !"
    exit 1
fi


docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_sqlite-semantic-$round sqlsim_sqlite
docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_mariadb-semantic-$round sqlsim_mariadb
docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_duckdb-semantic-$round sqlsim_duckdb
docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_postgres-semantic-$round sqlsim_postgres

docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_sqlite-semantic-sub-$round sqlsim_sqlite
docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_mariadb-semantic-sub-$round sqlsim_mariadb
docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_duckdb-semantic-sub-$round sqlsim_duckdb
docker run -m 20gb --shm-size=10gb --cpus=3 -itd --name sqlmix_postgres-semantic-sub-$round sqlsim_postgres


docker exec -it sqlmix_sqlite-semantic-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz_with_log.sh' C-m;"

docker exec -it sqlmix_mariadb-semantic-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz_with_log.sh' C-m;"

docker exec -it sqlmix_duckdb-semantic-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz_with_log.sh' C-m;"

docker exec -it sqlmix_postgres-semantic-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz_with_log.sh' C-m;"

docker exec -it sqlmix_sqlite-semantic-sub-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz_reorder_only_with_log.sh' C-m;"

docker exec -it sqlmix_mariadb-semantic-sub-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz_reorder_only_with_log.sh' C-m;"

docker exec -it sqlmix_duckdb-semantic-sub-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz_reorder_only_with_log.sh' C-m;"

docker exec -it sqlmix_postgres-semantic-sub-$round bash -c "
tmux new-session -t fuzz -d;
tmux resize-pane -x 1000 -y 1000;
tmux send-keys -t fuzz:0 'bash /root/run_fuzz_reorder_only_with_log.sh' C-m;"
