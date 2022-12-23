#!/bin/bash

set -e

round=$1

if [[ -z "$round" ]]
then
    echo "set \$1 as the round number !"
    exit 1
fi

docker run -m 10gb --shm-size=5gb --cpus=1 -itd --name sqlancer_sqlite-$round sqlsim_sqlite
docker run -m 10gb --shm-size=5gb --cpus=1 -itd --name sqlsmith_sqlite-$round sqlsim_sqlite
docker run -m 10gb --shm-size=5gb --cpus=1 -itd --name squirrel_sqlite-$round sqlsim_sqlite
docker run -m 10gb --shm-size=5gb --cpus=1 -itd --name sqlmix_sqlite-$round sqlsim_sqlite

docker exec -it sqlancer_sqlite-$round bash -c "
tmux new-session -t fuzz -d;
tmux send-keys -t fuzz:0 '/root/run_sqlancer.sh' C-m;"

docker exec -it sqlsmith_sqlite-$round bash -c "
tmux new-session -t fuzz -d;
tmux send-keys -t fuzz:0 '/root/run_sqlsmith.sh' C-m;"

docker exec -it squirrel_sqlite-$round bash -c "
tmux new-session -t fuzz -d;
tmux send-keys -t fuzz:0 '/root/run_squirrel.sh' C-m;"

docker exec -it sqlmix_sqlite-$round bash -c "
tmux new-session -t fuzz -d;
tmux send-keys -t fuzz:0 '/root/run_fuzz.sh' C-m;"