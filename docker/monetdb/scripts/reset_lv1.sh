#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || (echo "the script should run in griffin docker container."; exit 1) || exit 1 

port_to_use="$1"
exe_dir="$2"

if [ -z "$port_to_use" ]
then
    echo "Please specific the port to use as \$1."
    exit 1
fi

if [ -z "$exe_dir" ]
then
    exe_dir=/root/bin_original/usr/local/bin/
fi

data_dir=/workspace/fuzzing/monetdb_data/data_"$port_to_use"
exe_name=mon"$port_to_use"
exe_path=/workspace/fuzzing/monetdb_data/"$exe_name"

rm -rf "$exe_path"

while killall -9 "$exe_name"
do
    echo "waiting killing done..."
    sleep 1
done

lib_dir="$exe_dir"/../lib
rm -rf "$data_dir"
mkdir -p "$data_dir"
ln -s "$exe_dir"/mserver5 "$exe_path"
# "$exe_dir"/monetdbd create "$data_dir"
# "$exe_dir"/monetdbd start  "$data_dir"
# "$exe_dir"/monetdb create test
# "$exe_dir"/monetdb release test
# "$exe_dir"/monetdb start test

echo "$lib_dir" | tr ' ' ':'
/workspace/binaries/attaching_all_child \
/workspace/binaries/timeout -s 2000000 \
env LD_LIBRARY_PATH="$lib_dir":"$lib_dir"/monetdb5 \
LD_PRELOAD="$(echo "$lib_dir"/* "$lib_dir"/monetdb5/* | tr ' ' ':')" \
"$exe_path" --in-memory --set mapi_port="$port_to_use" &

echo -e "user=monetdb\npassword=monetdb" > /root/.monetdb

while ! LD_LIBRARY_PATH=/root/bin_original/usr/local/lib/ /root/bin_original/usr/local/bin/mclient -p "$port_to_use" < /dev/null
do
    echo "try odbc connect..."
    sleep 1
done 
