#!/bin/bash

echo "Hint: \$1 means the port number. 1433 is the default."

portnum=${1:-1433}

SCRIPT_DIR=$(dirname -- "$( readlink -f -- "$0"; )")

set -e

cd "$SCRIPT_DIR"
docker build -t sql-server ./sqlserver-hack/mssql-docker-zfs/
docker run --ipc=host --cap-add=SYS_PTRACE --cpus=20 -m 60G -d --name sqlserver-container-$portnum -e 'ACCEPT_EULA=Y' -e 'MSSQL_SA_PASSWORD=<YourStrong!Passw0rd>' -p $portnum:1433 sql-server
