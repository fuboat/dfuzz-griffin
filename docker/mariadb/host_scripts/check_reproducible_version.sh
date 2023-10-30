#!/bin/bash

versions="11.0.3
10.11.5
10.10.6
10.9.8
10.8.8
10.7.8
10.6.15
11.0.2
10.11.2
10.10.2
10.9.2
10.8.2
10.7.1
10.6.0"

for v in $versions; do
    docker container rm -f some-mariadb-"$v" &
done

wait

for v in $versions; do
    docker run --detach --name some-mariadb-"$v" --env MARIADB_USER=example-user --env MARIADB_PASSWORD=my_cool_secret --env MARIADB_ROOT_PASSWORD=my-secret-pw  mariadb:"$v" &
done

wait

for v in $versions; do
    while ! echo "select 1" | docker exec -i some-mariadb-"$v" mariadb --password="my-secret-pw" mysql; do
        echo "wait the server starting ..."
        sleep 1
    done
done

tmpfile="$(mktemp)"
cat > "$tmpfile"

for v in $versions; do
    cat "$tmpfile" | tr '\0' '\n' | timeout 2s docker exec -i some-mariadb-"$v" mariadb --password="my-secret-pw" mysql -f
done

rm /tmp/versions

for v in $versions; do
    if ! echo "select 1" | docker exec -i some-mariadb-"$v" mariadb --password="my-secret-pw" mysql
    then 
        echo "$v" >> /tmp/versions
    fi
done 

rm "$tmpfile"
