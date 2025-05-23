#!/bin/bash

usage() { 
  cat <<_EOF_
Usage: $0 [ options ] -- target_db

Required parameters:
  -d target_db      - the DBMS to fuzz. These values are valid: postgres, clickhouse. 

Optional parameters:

  -p postgres_uri   - the postgres_uri for custom mutator's metadata storage. Enabling it can save the memory usage of the fuzzer.
_EOF_
}

target_db=""
postgres_uri=""

while getopts ":d:p:" o; do
    case "${o}" in
        d)
            target_db=${OPTARG}
            ;;
        p)
            postgres_uri=${OPTARG}
            ;;
        *)
            usage
            ;;
    esac
done
shift $((OPTIND-1))

if [ -z "${target_db}" ]; then
    usage
    exit 1
fi

if [ -n "${postgres_uri}" ]; then
    if ! psql "${postgres_uri}" < /dev/null ; then
        echo "ERROR: Cannot connect to ${postgres_uri}"
        exit 1
    fi
fi