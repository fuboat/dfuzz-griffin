#!/bin/bash

# set afl shmid
if [[ -e /tmp/wait_for_shmid ]]
then
    shmid="$(cat /tmp/wait_for_shmid)"
    ipcs | grep "$shmid" || { echo "Shmid in /tmp/wait_for_shmid not exist. set to empty."; shmid=""; }
fi 

if [[ -z "$shmid" ]]
then
    set -e __AFL_SHM_ID
else
    export __AFL_SHM_ID="$shmid"
fi

# kill virtuoso
while killall -9 virtuoso-t
do
    echo "waiting existing virtuoso to be killed..."
done

# reset virtuoso dir
rm -rf /virtuoso
mkdir /virtuoso
cp /root/virtuoso/binsrc/virtuoso/virtuoso.ini /virtuoso

cd /virtuoso/ || exit 1

# start the virtuoso instance
setsid /workspace/binaries/attaching_all_child /usr/local/virtuoso-opensource/bin/virtuoso-t -f ./virtuoso.ini &

while ! isql dsnForFuzzer dba dba -v < /dev/null
do 
    echo "waiting virtuoso start..."
    sleep 1

    if ! pgrep virtuoso-t
    then
        echo "start server failed."
        exit 1
    fi
done
