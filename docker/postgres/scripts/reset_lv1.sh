#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || (echo "the script should run in griffin docker container."; exit 1) || exit 1 

set -e
# shellcheck source=/dev/null
source "/workspace/scripts/base_env.sh"
set +e

port_to_use="$1"
exe_orig="$2"

if [ -z "$port_to_use" ]
then
    echo "Please specific the port to use as \$1."
    exit 1
fi

if [ -z "$exe_orig" ]
then
    exe_orig=/root/bin_original/usr/local/pgsql/bin/postgres
fi

export ASAN_OPTIONS="abort_on_error=1:detect_leaks=0"

data_dir=/workspace/fuzzing/pg_instance/pg_dir_"$port_to_use"/
exe_name=pg_c_"$port_to_use"
exe_path=/workspace/fuzzing/pg_instance/"$exe_name"

while killall -9 "$exe_name"
do
    echo "waiting killing done..."
    sleep 1
done

rm -rf "$data_dir"
rm -rf "$data_dir"/*
rm -rf "$data_dir"/.*
mkdir -p "$data_dir"
umount "$data_dir"
mount -t tmpfs -o size=2G tmpfs "$data_dir"
mkdir -p "$(dirname "$exe_path")"
chown -R postgres "$data_dir" "$(dirname "$exe_path")"
sudo -E -u postgres /root/bin_original/usr/local/pgsql/bin/initdb -D "$data_dir"
ln -sf "$exe_orig" "$exe_path"
sed -i 's/#statement_timeout = 0/statement_timeout = 1000/'            "$data_dir"/postgresql.conf
sed -i 's/#log_error_verbosity = default/log_error_verbosity = terse/' "$data_dir"/postgresql.conf
sed -i "s/#listen_addresses = 'localhost'/listen_addresses = '*'/"       "$data_dir"/postgresql.conf
echo "host    all             all             0.0.0.0/0               trust" >> "$data_dir"/pg_hba.conf
echo "create database x;" | sudo -E -u postgres "$exe_path" --single -D "$data_dir"
sudo -E -u postgres setsid /workspace/binaries/attaching_all_child "$exe_path" -D "$data_dir" -p "$port_to_use" > /dev/null &

while ! /root/bin_original/usr/local/pgsql/bin/psql --user=postgres -h localhost -p "$port_to_use" < /dev/null
do 
    echo "waiting database start..."
    sleep 1
done
