#!/bin/bash

rndname="$1"

SCRIPT_DIR=$(dirname -- "$( readlink -f -- "$0"; )")
cd "$SCRIPT_DIR"/ || exit 1

./fuzz_postgres_with_specific_seeds.sh --rndname=all2pg"$rndname"       --input /root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set/openai_mysql2postgres/   --input /root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set/openai_sqlite2postgres/  --cmin
./fuzz_postgres_with_specific_seeds.sh --rndname=allorigin"$rndname"    --input /root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set_with_zero/sqlite/        --input /root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set_with_zero/mysql/         --cmin
./fuzz_postgres_with_specific_seeds.sh --rndname=mysql2pg"$rndname"     --input /root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set/openai_mysql2postgres/
./fuzz_postgres_with_specific_seeds.sh --rndname mysqlorigin"$rndname"  --input /root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set_with_zero/mysql/
./fuzz_postgres_with_specific_seeds.sh --rndname sqliteorigin"$rndname" --input /root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set_with_zero/sqlite/
./fuzz_postgres_with_specific_seeds.sh --rndname sqlite2pg"$rndname"    --input /root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set/openai_sqlite2postgres/
./fuzz_postgres_with_specific_seeds.sh --rndname allall2pg"$rndname" --input /root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set/openai_mysql2postgres/ --input /root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set/openai_sqlite2postgres/ --cmin --input /root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set_with_zero/postgres/
./fuzz_postgres_with_specific_seeds.sh --rndname allallorigin"$rndname" --input /root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set_with_zero/sqlite/ --input /root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set_with_zero/mysql/ --cmin --input /root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set_with_zero/postgres/
./fuzz_postgres_with_specific_seeds.sh --rndname=pgself"$rndname"       --input /root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set_with_zero/postgres/
