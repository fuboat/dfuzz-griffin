SELECT (SELECT 1 AS x GROUP BY CUBE (x)) FROM performance_schema.session_status WINDOW x AS (ORDER BY (WITH x(x) AS (SELECT '1993-12-25') SELECT 1 FROM x WHERE (WITH x AS (SELECT RANK() OVER (ORDER BY x)) SELECT x FROM (SELECT * FROM x WHERE (SELECT 19700101 FROM x)) AS x)));

/*
#0  0x0000000000ef05a3 in std::_Function_handler<bool (Table_ref*), Query_block::nest_derived(THD*, Item*, mem_root_deque<Table_ref*>*, Table_ref*)::{lambda(Table_ref*)#1}>::_M_invoke(std::_Any_data const&, Table_ref*&&) ()
#1  0x0000000000ef3d5b in walk_join_list(mem_root_deque<Table_ref*>&, std::function<bool (Table_ref*)>) ()
#2  0x0000000000f01bb4 in Query_block::nest_derived(THD*, Item*, mem_root_deque<Table_ref*>*, Table_ref*) ()
#3  0x0000000000f022da in Query_block::synthesize_derived(THD*, Query_expression*, Item*, bool, bool) ()
#4  0x0000000000f0255d in Query_block::transform_subquery_to_derived(THD*, Table_ref**, Query_expression*, Item_subselect*, bool, bool, Item*, Item*) ()
#5  0x0000000000f08aea in Query_block::transform_scalar_subqueries_to_join_with_derived(THD*) ()
#6  0x0000000000f0a0e0 in Query_block::prepare(THD*, mem_root_deque<Item*>*) ()
#7  0x0000000000f9507d in Query_expression::prepare(THD*, Query_result*, mem_root_deque<Item*>*, unsigned long long, unsigned long long) ()
#8  0x000000000125b94d in Item_subselect::fix_fields(THD*, Item**) ()
#9  0x000000000125bab1 in Item_singlerow_subselect::fix_fields(THD*, Item**) ()
#10 0x00000000011fe38f in Item_func::fix_func_arg(THD*, Item**) ()
#11 0x00000000011fe507 in Item_func::fix_fields(THD*, Item**) ()
#12 0x0000000000ef34da in Query_block::setup_conds(THD*) ()
#13 0x0000000000f0942a in Query_block::prepare(THD*, mem_root_deque<Item*>*) ()
#14 0x0000000000f9507d in Query_expression::prepare(THD*, Query_result*, mem_root_deque<Item*>*, unsigned long long, unsigned long long) ()
#15 0x000000000125b94d in Item_subselect::fix_fields(THD*, Item**) ()
#16 0x000000000125bab1 in Item_singlerow_subselect::fix_fields(THD*, Item**) ()
#17 0x0000000000efe76a in find_order_in_list(THD*, Bounds_checked_array<Item*>, Table_ref*, ORDER*, mem_root_deque<Item*>*, bool, bool) ()
#18 0x000000000127e96d in Window::resolve_window_ordering(THD*, Bounds_checked_array<Item*>, Table_ref*, mem_root_deque<Item*>*, ORDER*, bool) ()
#19 0x000000000128168f in Window::setup_windows1(THD*, Query_block*, Bounds_checked_array<Item*>, Table_ref*, mem_root_deque<Item*>*, List<Window>*) ()
#20 0x0000000000f09fd3 in Query_block::prepare(THD*, mem_root_deque<Item*>*) ()
#21 0x0000000000f10c44 in Sql_cmd_select::prepare_inner(THD*) ()
#22 0x0000000000f11049 in Sql_cmd_dml::prepare(THD*) ()
#23 0x0000000000f1ca4c in Sql_cmd_dml::execute(THD*) ()
#24 0x0000000000eb7055 in mysql_execute_command(THD*, bool) ()
#25 0x0000000000ebaacb in dispatch_sql_command(THD*, Parser_state*) ()
#26 0x0000000000ebc9ec in dispatch_command(THD*, COM_DATA const*, enum_server_command) ()
#27 0x0000000000ebd42b in do_command(THD*) ()
#28 0x000000000101e628 in handle_connection ()
#29 0x00000000029253e4 in pfs_spawn_thread ()
#30 0x00007f4c8e6961da in start_thread () from target:/lib64/libpthread.so.0
#31 0x00007f4c8cc44e73 in clone () from target:/lib64/libc.so.6
*/

/*
2024-03-17T14:49:39.625743Z 0 [System] [MY-015015] [Server] MySQL Server - start.
2024-03-17T14:49:39.866288Z 0 [System] [MY-010116] [Server] /usr/sbin/mysqld (mysqld 8.3.0) starting as process 1
2024-03-17T14:49:39.875180Z 1 [System] [MY-013576] [InnoDB] InnoDB initialization has started.
2024-03-17T14:49:40.733406Z 1 [System] [MY-013577] [InnoDB] InnoDB initialization has ended.
2024-03-17T14:49:40.890830Z 0 [System] [MY-010229] [Server] Starting XA crash recovery...
2024-03-17T14:49:40.903076Z 0 [System] [MY-010232] [Server] XA crash recovery finished.
2024-03-17T14:49:40.988441Z 0 [Warning] [MY-010068] [Server] CA certificate ca.pem is self signed.
2024-03-17T14:49:40.988492Z 0 [System] [MY-013602] [Server] Channel mysql_main configured to support TLS. Encrypted connections are now supported for this channel.
2024-03-17T14:49:40.994537Z 0 [Warning] [MY-011810] [Server] Insecure configuration for --pid-file: Location '/var/run/mysqld' in the path is accessible to all OS users. Consider choosing a different directory.
2024-03-17T14:49:41.021893Z 0 [System] [MY-011323] [Server] X Plugin ready for connections. Bind-address: '::' port: 33060, socket: /var/run/mysqld/mysqlx.sock
2024-03-17T14:49:41.022054Z 0 [System] [MY-010931] [Server] /usr/sbin/mysqld: ready for connections. Version: '8.3.0'  socket: '/var/run/mysqld/mysqld.sock'  port: 3306  MySQL Community Server - GPL.
2024-03-17T14:50:13Z UTC - mysqld got signal 11 ;
Most likely, you have hit a bug, but this error can also be caused by malfunctioning hardware.
BuildID[sha1]=1428545f217a1168928a1715e8fa851a4c11e276
Thread pointer: 0x7f4c00000fc0
Attempting backtrace. You can use the following information to find out
where mysqld died. If you see no messages after this, something went
terribly wrong...
stack_bottom = 7f4c747f7c10 thread_stack 0x100000
 #0 0x102e831 <unknown>
 #1 0x102e9f4 <unknown>
 #2 0x7f4c8e6a0d3f <unknown>
 #3 0xef05a3 <unknown>
 #4 0xef3d5a <unknown>
 #5 0xf01bb3 <unknown>
 #6 0xf022d9 <unknown>
 #7 0xf0255c <unknown>
 #8 0xf08ae9 <unknown>
 #9 0xf0a0df <unknown>
 #10 0xf9507c <unknown>
 #11 0x125b94c <unknown>
 #12 0x125bab0 <unknown>
 #13 0x11fe38e <unknown>
 #14 0x11fe506 <unknown>
 #15 0xef34d9 <unknown>
 #16 0xf09429 <unknown>
 #17 0xf9507c <unknown>
 #18 0x125b94c <unknown>
 #19 0x125bab0 <unknown>
 #20 0xefe769 <unknown>
 #21 0x127e96c <unknown>
 #22 0x128168e <unknown>
 #23 0xf09fd2 <unknown>
 #24 0xf10c43 <unknown>
 #25 0xf11048 <unknown>
 #26 0xf1ca4b <unknown>
 #27 0xeb7054 <unknown>
 #28 0xebaaca <unknown>
 #29 0xebc9eb <unknown>
 #30 0xebd42a <unknown>
 #31 0x101e627 <unknown>
 #32 0x29253e3 <unknown>
 #33 0x7f4c8e6961d9 <unknown>
 #34 0x7f4c8cc44e72 <unknown>
 #35 0xffffffffffffffff <unknown>

Trying to get some variables.
Some pointers may be invalid and cause the dump to abort.
Query (7f4c0023cc30): SELECT (SELECT 1 AS x GROUP BY CUBE (x)) FROM performance_schema.session_status WINDOW x AS (ORDER BY (WITH x(x) AS (SELECT '1993-12-25') SELECT 1 FROM x WHERE (WITH x AS (SELECT RANK() OVER (ORDER BY x)) SELECT x FROM (SELECT * FROM x WHERE (SELECT 19700101 FROM x)) AS x)))
Connection ID (thread ID): 8
Status: NOT_KILLED

The manual page at http://dev.mysql.com/doc/mysql/en/crashing.html contains
information that should help you find out what is causing the crash.
*/