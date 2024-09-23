Compile the latest branch with address sanitizer.

```sh
git clone https://github.com/duckdb/duckdb.git /root/duckdb_master --depth 1
cmake /root/duckdb_master/ -DENABLE_SANITIZER=ON -DFORCE_ASSERT=ON -DFORCE_SANITIZER=ON -DCMAKE_BUILD_TYPE=RelWithDebInfo -DBUILD_ODBC_DRIVER=ON
```