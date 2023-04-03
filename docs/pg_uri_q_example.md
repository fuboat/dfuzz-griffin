```sql
select iso.metadata_isomorphism, convert_from((select stmt_content from stmt natural join stmt_metadata_isomorphism where metadata_isomorphism = iso.metadata_isomorphism limit 1), 'UTF-8') 
from (select distinct metadata_isomorphism from stmt_metadata_isomorphism order by metadata_isomorphism) as iso;
```

```sql




select iso.metadata_isomorphism, convert_from((select stmt_content from postgres.stmt natural join postgres.stmt_metadata_isomorphism where metadata_isomorphism = iso.metadata_isomorphism limit 1), 'UTF-8'), convert_from((select stmt_content from stmt natural join stmt_metadata_isomorphism where metadata_isomorphism = iso.metadata_isomorphism limit 1), 'UTF-8') 
from (select distinct metadata_isomorphism from postgres.stmt_metadata_isomorphism natural join stmt_metadata_isomorphism order by metadata_isomorphism) as iso;
```

```sql
-- 控制宽度
\pset format wrapped columns 10

-- 行间分割线
\x
\pset recordsep '\n--------\n'

-- 分割线 v2
\x auto
\pset format aligned
\pset border 0
\pset columns 14
\pset expanded off
\pset recordsep '\n'
```

```bash
# translate testcases example.

exe_path=/root/jingzhou_workspace/dfuzz-griffin/docker/common/bld_griffin/extensions/transform_testcase
src_case_dir_path=/mnt/jingzhou_workspace/sqlsim/input-set/duckdb/
dst_case_dir_path=/root/jingzhou_workspace/dfuzz-griffin/docker/input-set/duckdb2sqlserver
dsn_name=sqlserver
case_pg_uri="postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres?options=-c%20search_path%3Dduckdb"

for x in /mnt/jingzhou_workspace/sqlsim/input-set/duckdb/*;
do
    case_path_basename="$(basename "$x")";
    "$exe_path" \
    --case_path="$x" \
    --dsn="$dsn_name" \
    --case_pg_uri="$case_pg_uri" \
    --output_case_path="$dst_case_dir_path"/"$case_path_basename" \
    --pg_uri=""
done
```