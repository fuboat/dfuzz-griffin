#/bin/bash

for x in /root/default.profraw*
do
    pid=${x:21}
    if [[ ! -d /proc/$pid ]]
    then
        rm -f $x
    fi
done
