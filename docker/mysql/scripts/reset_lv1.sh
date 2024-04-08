#!/bin/bash
# Delete other instances of the reset script.
[ -f /tmp/my_script.lock ] && kill -9 $(cat /tmp/my_script.lock) 2>/dev/null; echo $$ > /tmp/my_script.lock

port_to_use="$1"
exe_orig="$2"

if [ -z "$exe_orig" ]
then
    exe_orig=/root/bin_original/usr/local/mysql/bin/mysqld
fi

data_dir=/dev/shm/mysql_dir_"$port_to_use"/
exe_name=my_"$port_to_use"
exe_path=/workspace/fuzzing/"$exe_name"
socket_file=/tmp/mysql_"$port_to_use".socket
log_err_path=/workspace/logs/griffin.log

killall -9 mysqld
while killall -9 "$exe_name"
do
    echo "waiting the server shutdown..."
    sleep 0.3
done

rm -rf "$data_dir"
rm -rf "$data_dir"/*
rm -rf "$data_dir"/.*
mkdir -p "$data_dir"
# umount "$data_dir"
# mount -t tmpfs -o size=2G tmpfs "$data_dir"

ln -sf "$exe_orig" "$exe_path"
ln -s /root/bin_original/usr/local/mysql/lib /root/lib
/root/bin_original/usr/local/mysql/bin/mysqld --initialize-insecure --datadir="$data_dir" -uroot
# /root/bin_original/usr/local/mysql/bin/mysql_ssl_rsa_setup --datadir="$data_dir"

### new version:
# command_sub="
#     if ! /workspace/scripts/check_normal_exit.sh $exe_path --datadir=$data_dir --log-error=$log_err_path --pid-file=fuckpid.pid --disable-log-bin --mysqlx=0 --socket=$socket_file --port=$port_to_use -uroot
#     then
#         /workspace/scripts/script_after_force_exit.sh
#     elif grep 'where mysqld died. If you see no messages after this, something went\|AddressSanitizer' $log_err_path
#     then
#         /workspace/scripts/script_after_force_exit.sh
#     fi
# "
# setsid bash -c "$command_sub" &

### old version. It cannot get the backtrace of mysql.
setsid /workspace/binaries/attaching_all_child $exe_path --datadir=$data_dir --log-error=$log_err_path --pid-file=fuckpid.pid --disable-log-bin --mysqlx=0 --socket=$socket_file --port=$port_to_use -uroot &

while ! /root/bin_original/usr/local/mysql/bin/mysql --port="$port_to_use" -h localhost -u root --protocol=tcp < /dev/null
do
    echo "waiting the server start up..."
    sleep 1
done

setsid cpulimit -p "$(pidof "$exe_name")" -l 200 -k -s SIGKILL &