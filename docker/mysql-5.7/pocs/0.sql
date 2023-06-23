--- 使用 mysql 客户端（例如 /usr/local/mysql/bin/mysql) 连接到数据库

create table name (ujis text, FULLTEXT (ujis)) ENGINE = InnoDB;
xa start 'tx1';
insert into name values (202), (303);
xa end 'tx1';
xa prepare 'tx1';

--- 关闭当前的 client
--- 重新启动一个 client，执行下面的语句

drop table name;
xa commit 'tx1';

/*
[force_exit_all] #0 0x1a67962 (_Z10fts_commitP5trx_t+0x82)
[force_exit_all] #1 0x18fd5e2 (_Z14trx_commit_lowP5trx_tP5mtr_t+0x92)
[force_exit_all] #2 0x18ff021 (_Z10trx_commitP5trx_t+0x151)
[force_exit_all] #3 0x1900b0d (_Z20trx_commit_for_mysqlP5trx_t+0x26d)
[force_exit_all] #4 0x16e30a5 (_ZL22innobase_commit_by_xidP10handlertonP5xid_t+0x65)
[force_exit_all] #5 0x13c59e3 (_ZL19xacommit_handlertonP3THDP13st_plugin_intPv+0x63)
[force_exit_all] #6 0x12c0d9e (_Z24plugin_foreach_with_maskP3THDPPFcS0_P13st_plugin_intPvEijS3_+0x80e)
[force_exit_all] #7 0x12c0e7a (_Z24plugin_foreach_with_maskP3THDPFcS0_P13st_plugin_intPvEijS3_+0x3a)
[force_exit_all] #8 0x13c24f3 (_ZN17Sql_cmd_xa_commit15trans_xa_commitEP3THD+0x533)
[force_exit_all] #9 0x13c2c1f (_ZN17Sql_cmd_xa_commit7executeEP3THD+0x2f)
[force_exit_all] #10 0x128318f (_Z21mysql_execute_commandP3THDb+0x498f)
[force_exit_all] #11 0x127d67b (_Z11mysql_parseP3THDP12Parser_state+0x70b)
[force_exit_all] #12 0x127b02c (_Z16dispatch_commandP3THDPK8COM_DATA19enum_server_command+0x1fdc)
[force_exit_all] #13 0x127c79b (_Z10do_commandP3THD+0x3eb)
[force_exit_all] #14 0x13e27c4 (handle_connection+0x2c4)
[force_exit_all] #15 0x1b77cc0 (pfs_spawn_thread+0x180)
[force_exit_all] #16 0x7f33475fb609 (start_thread+0xd9)
[force_exit_all] #17 0x7f3346e14133 (clone+0x43)
*/