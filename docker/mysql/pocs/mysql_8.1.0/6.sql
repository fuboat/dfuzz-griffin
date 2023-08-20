WITH RECURSIVE x ( x ) AS ( SELECT ( SELECT 'x' ) ) SELECT * FROM x WHERE x IN ( WITH RECURSIVE x AS ( SELECT 1 UNION SELECT 'x' GROUP BY x HAVING x > 1 ORDER BY 1 DESC , x , x , x ) SELECT ( SELECT DISTINCT x FROM x WHERE x NOT IN ( WITH x AS ( SELECT 1 FROM x ) SELECT * FROM x WHERE x = ( x = 1 AND x != 1 ) AND ( x , x ) NOT IN ( ( 1 , 1 ) , ( 1 , 1 ) ) AND x = x ) ) FROM x WHERE x NOT IN ( SELECT * FROM x WHERE x LIKE 'x' AND x IN ( SELECT DISTINCT x FROM x WHERE ( 'x' ) ) AND NOT ( SELECT x + 1 FROM x GROUP BY x NOT IN ( SELECT x + 1 FROM x ) ) ) GROUP BY x HAVING 1.000000 / 1.000000 + 1 ) ; 

/*
2023-08-15T08:47:22Z UTC - mysqld got signal 11 ;
Most likely, you have hit a bug, but this error can also be caused by malfunctioning hardware.
BuildID[sha1]=d7ac26659c7ee3beb3659532a6c0d8c5618533a9
Thread pointer: 0x7fff7c000fe0
Attempting backtrace. You can use the following information to find out
where mysqld died. If you see no messages after this, something went
terribly wrong...
stack_bottom = 7fffcc510c10 thread_stack 0x100000
/usr/sbin/mysqld(my_print_stacktrace(unsigned char const*, unsigned long)+0x41) [0x2158f91]
/usr/sbin/mysqld(print_fatal_signal(int)+0x2a2) [0xff5d92]
/usr/sbin/mysqld(handle_fatal_signal+0xa5) [0xff5f45]
/lib64/libpthread.so.0(+0x12d40) [0x7ffff7bc0d40]
/usr/sbin/mysqld(Query_expression::num_visible_fields() const+0x32) [0xf5c862]
/usr/sbin/mysqld(Item_singlerow_subselect::result_type() const+0x36) [0x12108f6]
/usr/sbin/mysqld(types_allow_materialization(Item*, Item*)+0x20) [0xedc250]
/usr/sbin/mysqld() [0xe68b50]
/usr/sbin/mysqld(JOIN::make_join_plan()+0x10d0) [0xe786c0]
/usr/sbin/mysqld(JOIN::optimize(bool)+0xfc5) [0xe79f35]
/usr/sbin/mysqld(Query_block::optimize(THD*, bool)+0xc1) [0xedd021]
/usr/sbin/mysqld(Query_expression::optimize(THD*, TABLE*, bool, bool)+0xad) [0xf5ba7d]
/usr/sbin/mysqld(Item_subselect::exec(THD*)+0x268) [0x12127a8]
/usr/sbin/mysqld(Item_in_subselect::val_bool_naked()+0x38) [0x1215ba8]
/usr/sbin/mysqld(Item_in_optimizer::val_int()+0x198) [0x1156a68]
/usr/sbin/mysqld() [0xe6c531]
/usr/sbin/mysqld(JOIN::optimize(bool)+0x12bd) [0xe7a22d]
/usr/sbin/mysqld(Query_block::optimize(THD*, bool)+0xc1) [0xedd021]
/usr/sbin/mysqld(Query_expression::optimize(THD*, TABLE*, bool, bool)+0xad) [0xf5ba7d]
/usr/sbin/mysqld(Sql_cmd_dml::execute_inner(THD*)+0x34) [0xedbf44]
/usr/sbin/mysqld(Sql_cmd_dml::execute(THD*)+0x1e4) [0xee7314]
/usr/sbin/mysqld(mysql_execute_command(THD*, bool)+0xae5) [0xe82fb5]
/usr/sbin/mysqld(dispatch_sql_command(THD*, Parser_state*)+0x51b) [0xe8696b]
/usr/sbin/mysqld(dispatch_command(THD*, COM_DATA const*, enum_server_command)+0xe5e) [0xe87dbe]
/usr/sbin/mysqld(do_command(THD*)+0x15b) [0xe89d6b]
/usr/sbin/mysqld() [0xfe5fa8]
/usr/sbin/mysqld() [0x286ec74]
/lib64/libpthread.so.0(+0x81da) [0x7ffff7bb61da]
/lib64/libc.so.6(clone+0x43) [0x7ffff6165e73]

Trying to get some variables.
Some pointers may be invalid and cause the dump to abort.
Query (7fff7c00d4a0): WITH RECURSIVE x ( x ) AS ( SELECT ( SELECT 'x' ) ) SELECT * FROM x WHERE x IN ( WITH RECURSIVE x AS ( SELECT 1 UNION SELECT 'x' GROUP BY x HAVING x > 1 ORDER BY 1 DESC , x , x , x ) SELECT ( SELECT DISTINCT x FROM x WHERE x NOT IN ( WITH x AS ( SELECT 1 FROM x ) SELECT * FROM x WHERE x = ( x = 1 AND x != 1 ) AND ( x , x ) NOT IN ( ( 1 , 1 ) , ( 1 , 1 ) ) AND x = x ) ) FROM x WHERE x NOT IN ( SELECT * FROM x WHERE x LIKE 'x' AND x IN ( SELECT DISTINCT x FROM x WHERE ( 'x' ) ) AND NOT ( SELECT x + 1 FROM x GROUP BY x NOT IN ( SELECT x + 1 FROM x ) ) ) GROUP BY x HAVING 1.000000 / 1.000000 + 1 )
Connection ID (thread ID): 8
Status: NOT_KILLED

The manual page at http://dev.mysql.com/doc/mysql/en/crashing.html contains
information that should help you find out what is causing the crash.
*/

/*
AddressSanitizer:DEADLYSIGNAL
=================================================================
==2393633==ERROR: AddressSanitizer: SEGV on unknown address 0x000000000000 (pc 0x0000058a395f bp 0x7fffc650d2e0 sp 0x7fffc650d2d0 T42)
==2393633==The signal is caused by a READ memory access.
==2393633==Hint: address points to the zero page.
    #0 0x58a395f in Query_expression::is_set_operation() const /root/mysql-server/sql/sql_lex.h:2406:14
    #1 0x64880bd in Query_expression::num_visible_fields() const /root/mysql-server/sql/sql_union.cc:1959:10
    #2 0x5aab2e5 in Item_singlerow_subselect::result_type() const /root/mysql-server/sql/item_subselect.cc:1124:7
    #3 0x6365054 in types_allow_materialization(Item*, Item*) /root/mysql-server/sql/sql_select.cc:1229:27
    #4 0x61b0256 in semijoin_types_allow_materialization(Table_ref*) /root/mysql-server/sql/sql_optimizer.cc:6076:10
    #5 0x619dbc5 in optimize_semijoin_nests_for_materialization(JOIN*) /root/mysql-server/sql/sql_optimizer.cc:6562:7
    #6 0x61817e5 in JOIN::make_join_plan() /root/mysql-server/sql/sql_optimizer.cc:5357:19
    #7 0x617c8ab in JOIN::optimize(bool) /root/mysql-server/sql/sql_optimizer.cc:694:7
    #8 0x636798b in Query_block::optimize(THD*, bool) /root/mysql-server/sql/sql_select.cc:2013:13
    #9 0x648200e in Query_expression::optimize(THD*, TABLE*, bool, bool) /root/mysql-server/sql/sql_union.cc:1006:22
    #10 0x5aa8067 in Item_subselect::exec(THD*) /root/mysql-server/sql/item_subselect.cc:705:23
    #11 0x5aaf96a in Item_in_subselect::val_bool_naked() /root/mysql-server/sql/item_subselect.cc:1775:7
    #12 0x5a63cbd in Item_in_optimizer::val_int() /root/mysql-server/sql/item_cmpfunc.cc:2407:33
    #13 0x6182bca in make_join_query_block(JOIN*, Item*) /root/mysql-server/sql/sql_optimizer.cc:9560:48
    #14 0x617d332 in JOIN::optimize(bool) /root/mysql-server/sql/sql_optimizer.cc:779:7
    #15 0x636798b in Query_block::optimize(THD*, bool) /root/mysql-server/sql/sql_select.cc:2013:13
    #16 0x648200e in Query_expression::optimize(THD*, TABLE*, bool, bool) /root/mysql-server/sql/sql_union.cc:1006:22
    #17 0x636345f in Sql_cmd_dml::execute_inner(THD*) /root/mysql-server/sql/sql_select.cc:1007:13
    #18 0x6361eee in Sql_cmd_dml::execute(THD*) /root/mysql-server/sql/sql_select.cc:793:7
    #19 0x6284862 in mysql_execute_command(THD*, bool) /root/mysql-server/sql/sql_parse.cc:4797:29
    #20 0x6280c81 in dispatch_sql_command(THD*, Parser_state*) /root/mysql-server/sql/sql_parse.cc:5447:19
    #21 0x627c2cf in dispatch_command(THD*, COM_DATA const*, enum_server_command) /root/mysql-server/sql/sql_parse.cc:2112:7
    #22 0x627ef2d in do_command(THD*) /root/mysql-server/sql/sql_parse.cc:1459:18
    #23 0x6606923 in handle_connection(void*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:303:13
    #24 0x8f3b26d in pfs_spawn_thread(void*) /root/mysql-server/storage/perfschema/pfs.cc:3043:3
    #25 0x7ffff7fa3608 in start_thread /build/glibc-SzIz7B/glibc-2.31/nptl/pthread_create.c:477:8
    #26 0x7ffff7677132 in clone /build/glibc-SzIz7B/glibc-2.31/misc/../sysdeps/unix/sysv/linux/x86_64/clone.S:95

AddressSanitizer can not provide additional info.
SUMMARY: AddressSanitizer: SEGV /root/mysql-server/sql/sql_lex.h:2406:14 in Query_expression::is_set_operation() const
Thread T42 (connection) created by T0 here:
    #0 0x567d3ec in pthread_create (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x567d3ec)
    #1 0x8f3afef in pfs_spawn_thread_vc(unsigned int, unsigned int, my_thread_handle*, pthread_attr_t const*, void* (*)(void*), void*) /root/mysql-server/storage/perfschema/pfs.cc:3089:22
    #2 0x6606482 in Per_thread_connection_handler::add_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:420:7
    #3 0x5a453b1 in Connection_handler_manager::process_new_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_manager.cc:260:29
    #4 0x56e93b9 in Connection_acceptor<Mysqld_socket_listener>::connection_event_loop() /root/mysql-server/sql/conn_handler/connection_acceptor.h:65:41
    #5 0x56dc63d in mysqld_main(int, char**) /root/mysql-server/sql/mysqld.cc:8355:27
    #6 0x7ffff757c082 in __libc_start_main /build/glibc-SzIz7B/glibc-2.31/csu/../csu/libc-start.c:308:16

==2393633==ABORTING
*/