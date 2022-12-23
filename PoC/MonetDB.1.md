## PoC

SELECT avg(42) over (order by row_number() over ());
SELECT 1;

## 复现步骤

使用 MonetDB ODBC Driver 11.44.0 发送 PoC 中的 SQL 指令至 MonetDB Server 11.43.13，随后

MonetDB 的 mserver5 进程将会崩溃
（左下角top界面，/usr/local/bin/mserver5 崩溃并被重启，其进程的 PID 发生改变）。

MonetDB 的 ODBC Driver 将会崩溃
（右上角命令行界面， Assertion Failure）。
