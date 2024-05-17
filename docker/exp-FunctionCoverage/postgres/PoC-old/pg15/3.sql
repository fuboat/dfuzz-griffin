-- 这个 bug 比较特殊。执行完测例不会有什么现象，但退出 client 之后再连接后，会提示 failed: PANIC:  could not open critical system index 2662.
-- 复现方式：
-- docker container rm some-postgres -f
-- docker run --name some-postgres -p 5432:5432 -e POSTGRES_PASSWORD=mysecretpassword -d postgres:15.1
-- docker exec -i some-postgres psql --user=postgres < ./PoC/pg15/3.sql
-- docker exec -it some-postgres psql --user=postgres     ## 提示连接失败

CREATE VIEW col AS SELECT * FROM pg_catalog.pg_class;
CREATE ROLE regress_execute_server_program IN ROLE pg_execute_server_program;
ALTER TABLE col ALTER COLUMN b DROP DEFAULT,
              ALTER COLUMN y
                  SET DEFAULT ('{"This", "is", "' || foo(1) ||
                               '", "fantasy"}')::text[];
DELETE FROM col;
