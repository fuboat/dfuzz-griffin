SELECT (WITH x(x) AS (SELECT 1) SELECT * FROM x WHERE x IN (AVG(0.777778))) FROM (SELECT '[1,2,3]' AS x) AS ss GROUP BY ROLLUP (x);

/*
#0  0x000000000126605e in Item_rollup_sum_switcher::val_decimal(my_decimal*) ()
#1  0x00000000011761b3 in Item_ref::val_decimal(my_decimal*) ()
#2  0x00000000011af8d0 in Arg_comparator::compare_decimal() ()
#3  0x00000000011a11ec in Item_func_eq::val_int() ()
#4  0x00000000014274ec in FilterIterator::Read() ()
#5  0x0000000000f92b10 in Query_expression::ExecuteIteratorQuery(THD*) ()
#6  0x0000000000f92eb0 in Query_expression::execute(THD*) ()
#7  0x00000000013d4d48 in Table_ref::materialize_derived(THD*) ()
#8  0x0000000000ead303 in JOIN::optimize(bool) ()
#9  0x0000000000f12bc1 in Query_block::optimize(THD*, bool) ()
#10 0x0000000000f9190d in Query_expression::optimize(THD*, TABLE*, bool, bool) ()
#11 0x0000000000f12c23 in Query_block::optimize(THD*, bool) ()
#12 0x0000000000f9190d in Query_expression::optimize(THD*, TABLE*, bool, bool) ()
#13 0x0000000000f11ac4 in Sql_cmd_dml::execute_inner(THD*) ()
#14 0x0000000000f1caef in Sql_cmd_dml::execute(THD*) ()
#15 0x0000000000eb7055 in mysql_execute_command(THD*, bool) ()
#16 0x0000000000ebaacb in dispatch_sql_command(THD*, Parser_state*) ()
#17 0x0000000000ebc9ec in dispatch_command(THD*, COM_DATA const*, enum_server_command) ()
#18 0x0000000000ebd42b in do_command(THD*) ()
#19 0x000000000101e628 in handle_connection ()
#20 0x00000000029253e4 in pfs_spawn_thread ()
#21 0x00007fadd404d1da in start_thread () from target:/lib64/libpthread.so.0
#22 0x00007fadd25fbe73 in clone () from target:/lib64/libc.so.6
*/

/*
2024-03-17T15:11:13.577944Z 0 [System] [MY-015015] [Server] MySQL Server - start.
2024-03-17T15:11:13.814198Z 0 [System] [MY-010116] [Server] /usr/sbin/mysqld (mysqld 8.3.0) starting as process 1
2024-03-17T15:11:13.824749Z 1 [System] [MY-013576] [InnoDB] InnoDB initialization has started.
2024-03-17T15:11:14.241012Z 1 [System] [MY-013577] [InnoDB] InnoDB initialization has ended.
2024-03-17T15:11:14.407167Z 0 [System] [MY-010229] [Server] Starting XA crash recovery...
2024-03-17T15:11:14.417282Z 0 [System] [MY-010232] [Server] XA crash recovery finished.
2024-03-17T15:11:14.508659Z 0 [Warning] [MY-010068] [Server] CA certificate ca.pem is self signed.
2024-03-17T15:11:14.508706Z 0 [System] [MY-013602] [Server] Channel mysql_main configured to support TLS. Encrypted connections are now supported for this channel.
2024-03-17T15:11:14.511279Z 0 [Warning] [MY-011810] [Server] Insecure configuration for --pid-file: Location '/var/run/mysqld' in the path is accessible to all OS users. Consider choosing a different directory.
2024-03-17T15:11:14.535865Z 0 [System] [MY-011323] [Server] X Plugin ready for connections. Bind-address: '::' port: 33060, socket: /var/run/mysqld/mysqlx.sock
2024-03-17T15:11:14.535890Z 0 [System] [MY-010931] [Server] /usr/sbin/mysqld: ready for connections. Version: '8.3.0'  socket: '/var/run/mysqld/mysqld.sock'  port: 3306  MySQL Community Server - GPL.
2024-03-17T15:12:35Z UTC - mysqld got signal 11 ;
Most likely, you have hit a bug, but this error can also be caused by malfunctioning hardware.
BuildID[sha1]=1428545f217a1168928a1715e8fa851a4c11e276
Thread pointer: 0x7fad50000fc0
Attempting backtrace. You can use the following information to find out
where mysqld died. If you see no messages after this, something went
terribly wrong...
stack_bottom = 7fadbc1a7c10 thread_stack 0x100000
 #0 0x102e831 <unknown>
 #1 0x102e9f4 <unknown>
 #2 0x7fadd4057d3f <unknown>
 #3 0x126605e <unknown>
 #4 0x11761b2 <unknown>
 #5 0x11af8cf <unknown>
 #6 0x11a11eb <unknown>
 #7 0x14274eb <unknown>
 #8 0xf92b0f <unknown>
 #9 0xf92eaf <unknown>
 #10 0x13d4d47 <unknown>
 #11 0xead302 <unknown>
 #12 0xf12bc0 <unknown>
 #13 0xf9190c <unknown>
 #14 0xf12c22 <unknown>
 #15 0xf9190c <unknown>
 #16 0xf11ac3 <unknown>
 #17 0xf1caee <unknown>
 #18 0xeb7054 <unknown>
 #19 0xebaaca <unknown>
 #20 0xebc9eb <unknown>
 #21 0xebd42a <unknown>
 #22 0x101e627 <unknown>
 #23 0x29253e3 <unknown>
 #24 0x7fadd404d1d9 <unknown>
 #25 0x7fadd25fbe72 <unknown>
 #26 0xffffffffffffffff <unknown>

Trying to get some variables.
Some pointers may be invalid and cause the dump to abort.
Query (7fad5023cc30): SELECT (WITH x(x) AS (SELECT 1) SELECT * FROM x WHERE x IN (AVG(0.777778))) FROM (SELECT '[1,2,3]' AS x) AS ss GROUP BY ROLLUP (x)
Connection ID (thread ID): 8
Status: NOT_KILLED

The manual page at http://dev.mysql.com/doc/mysql/en/crashing.html contains
information that should help you find out what is causing the crash.
*/