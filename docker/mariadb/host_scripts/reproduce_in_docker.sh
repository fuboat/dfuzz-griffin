#!/bin/bash

SCRIPT_DIR=$(dirname -- "$(readlink -f -- "$0")")

## 默认每个测例使用一个新的 container 
docker container rm some-mariadb -f
docker run --detach --name some-mariadb --env MARIADB_USER=example-user --env MARIADB_PASSWORD=my_cool_secret --env MARIADB_ROOT_PASSWORD=my-secret-pw  mariadb:11.1.2

## 检查服务器是否启动完毕，如不接收，认为服务器尚未启动完成
while ! echo "select 1" | docker exec -i some-mariadb mariadb --password="my-secret-pw" mysql
do
    echo "wait the server starting ..."
    sleep 1
done

tmpfile="$(mktemp)"

## 从标准输入流中读取测例内容，输入到 client 中
cat > "$tmpfile"
cat "$tmpfile" | tr '\0' '\n' | docker exec -i some-mariadb mariadb --password="my-secret-pw" mysql -f
rm "$tmpfile"

## 检查服务器是否依然接收 select 语句，如不接收，认为服务器崩溃
if ! echo "select 1" | docker exec -i some-mariadb mariadb --password="my-secret-pw" mysql
then 
    # server crashed.
    echo "Server crashed." 1>&2
    kill -SIGABRT $$
else
    echo "Server normal." 1>&2
fi
