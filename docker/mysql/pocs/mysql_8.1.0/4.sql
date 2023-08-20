WITH RECURSIVE x ( x ) AS ( WITH RECURSIVE x ( x ) AS ( SELECT 1 UNION SELECT x + 1 FROM x WHERE x < 1 ) SELECT * FROM x WHERE x % 1.000000 * x BETWEEN 1.000000 * 1.000000 * 1.000000 * 1.000000 AND 1 GROUP BY x HAVING x + ( 1 * x ) + ( 1 * x ) + 1 UNION SELECT 'x' FROM x WHERE ( x IN ( SELECT x FROM x ) AND x IN ( SELECT * FROM x WHERE ( 'x' LIKE x OR x LIKE 'x' ) ) ) AND ( select 1 , 1 , 1 ) IN ( ( 1 , NULL , 1 ) , ( 1 , 1 , 1 ) , ( 1 , 1 , 1 ) ) GROUP BY x HAVING x + ( 1 * x ) + ( 1 % 1.000000 * x BETWEEN 1.000000 * 1.000000 * 1.000000 * 1.000000 AND 1 ) + 1 ORDER BY 1 DESC ) SELECT * FROM x WHERE x IN ( WITH RECURSIVE x ( x ) AS ( SELECT 1 UNION SELECT 1 UNION SELECT 1 UNION SELECT 1 INTERSECT SELECT 1 UNION SELECT 1 UNION SELECT 1 UNION SELECT 1 UNION SELECT 1 ) SELECT 'x' LIKE 'x' FROM x WHERE x NOT IN ( WITH RECURSIVE x ( x ) AS ( SELECT 1 UNION SELECT 1 GROUP BY ( SELECT 1 UNION SELECT x + 1 ) > 1 ) SELECT * FROM x WHERE ( NOT ( x < 1 ) AND NOT ( 1 > 1 ) ) IN ( SELECT 'x' LIKE 'x' FROM x WHERE x IN ( WITH RECURSIVE x ( x ) AS ( SELECT 1 UNION SELECT 1 GROUP BY ( SELECT 1 UNION SELECT x ORDER BY ( SELECT x + 1 ) > 1 ) ) SELECT * FROM x WHERE x IN ( SELECT ( SELECT 'x' ) FROM x WHERE ( ( SELECT 1 FROM x ) IN ( SELECT 1 FROM x GROUP BY x HAVING x > 1 ) ) - ( 1 ) IN ( WITH RECURSIVE x AS ( SELECT 1 UNION SELECT x + 1 FROM x WHERE 1 + 1 < - 1 ) SELECT * FROM x WHERE x = ( SELECT x FROM x ) GROUP BY ( SELECT 1 UNION SELECT x ORDER BY ( SELECT x + 1 ) > 1 ) ) ) ) ) ) );

/*
2023-08-15T08:37:34Z UTC - mysqld got signal 11 ;
Most likely, you have hit a bug, but this error can also be caused by malfunctioning hardware.
BuildID[sha1]=d7ac26659c7ee3beb3659532a6c0d8c5618533a9
Thread pointer: 0x7fff60000fc0
Attempting backtrace. You can use the following information to find out
where mysqld died. If you see no messages after this, something went
terribly wrong...
stack_bottom = 7fffcc510c10 thread_stack 0x100000
/usr/sbin/mysqld(my_print_stacktrace(unsigned char const*, unsigned long)+0x41) [0x2158f91]
/usr/sbin/mysqld(print_fatal_signal(int)+0x2a2) [0xff5d92]
/usr/sbin/mysqld(handle_fatal_signal+0xa5) [0xff5f45]
/lib64/libpthread.so.0(+0x12d40) [0x7ffff7bc0d40]
/usr/sbin/mysqld(Item_singlerow_subselect::val_str(String*)+0x55) [0x1211b35]
/usr/sbin/mysqld(Item::evaluate(THD*, String*)+0x67) [0x1148577]
/usr/sbin/mysqld(Item::update_null_value()+0x72) [0x11486f2]
/usr/sbin/mysqld(Item_subselect::is_null()+0x15) [0x120fbf5]
/usr/sbin/mysqld(in_row::find_item(Item*)+0x3d) [0x1157f3d]
/usr/sbin/mysqld(Item_func_in::val_int()+0x41) [0x116aa61]
/usr/sbin/mysqld(Item::val_bool()+0xcc) [0x11325dc]
/usr/sbin/mysqld(eval_const_cond(THD*, Item*, bool*)+0x1d) [0x11b77fd]
/usr/sbin/mysqld(remove_eq_conds(THD*, Item*, Item**, Item::cond_result*)+0x34f) [0xe6a36f]
/usr/sbin/mysqld(remove_eq_conds(THD*, Item*, Item**, Item::cond_result*)+0xe6) [0xe6a106]
/usr/sbin/mysqld(optimize_cond(THD*, Item**, COND_EQUAL**, mem_root_deque<Table_ref*>*, Item::cond_result*)+0x1c8) [0xe750d8]
/usr/sbin/mysqld(JOIN::optimize(bool)+0x78c) [0xe796fc]
/usr/sbin/mysqld(Query_block::optimize(THD*, bool)+0xc1) [0xedd021]
/usr/sbin/mysqld(Query_expression::optimize(THD*, TABLE*, bool, bool)+0xad) [0xf5ba7d]
/usr/sbin/mysqld(Table_ref::optimize_derived(THD*)+0x43) [0x138b8b3]
/usr/sbin/mysqld(JOIN::optimize(bool)+0x3d3) [0xe79343]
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
Query (7fff6000d480): WITH RECURSIVE x ( x ) AS ( WITH RECURSIVE x ( x ) AS ( SELECT 1 UNION SELECT x + 1 FROM x WHERE x < 1 ) SELECT * FROM x WHERE x % 1.000000 * x BETWEEN 1.000000 * 1.000000 * 1.000000 * 1.000000 AND 1 GROUP BY x HAVING x + ( 1 * x ) + ( 1 * x ) + 1 UNION SELECT 'x' FROM x WHERE ( x IN ( SELECT x FROM x ) AND x IN ( SELECT * FROM x WHERE ( 'x' LIKE x OR x LIKE 'x' ) ) ) AND ( select 1 , 1 , 1 ) IN ( ( 1 , NULL , 1 ) , ( 1 , 1 , 1 ) , ( 1 , 1 , 1 ) ) GROUP BY x HAVING x + ( 1 * x ) + ( 1 % 1.000000 * x BETWEEN 1.000000 * 1.000000 * 1.000000 * 1.000000 AND 1 ) + 1 ORDER BY 1 DESC ) SELECT * FROM x WHERE x IN ( WITH RECURSIVE x ( x ) AS ( SELECT 1 UNION SELECT 1 UNION SELECT 1 UNION SELECT 1 INTERSECT SELECT 1 UNION SELECT 1 UNION SELECT 1 UNION SELECT 1 UNION SELECT 1 ) SELECT 'x' LIKE 'x' FROM x WHERE x NOT IN ( WITH RECURSIVE x ( x ) AS ( SELECT 1 UNION SELECT 1 GROUP BY ( SELECT 1 UNION SELECT x + 1 ) > 1 ) SELECT * FROM x WHERE ( NOT ( x < 1 ) AND NOT ( 1 > 1 ) ) IN ( SELECT 'x' LIKE 'x' FROM x WHERE x IN ( W
Connection ID (thread ID): 8
Status: NOT_KILLED

The manual page at http://dev.mysql.com/doc/mysql/en/crashing.html contains
information that should help you find out what is causing the crash.
*/

/*
AddressSanitizer:DEADLYSIGNAL
=================================================================
==2391599==ERROR: AddressSanitizer: SEGV on unknown address 0x0000000000a7 (pc 0x000005aac171 bp 0x7fffc650d450 sp 0x7fffc650d440 T42)
==2391599==The signal is caused by a READ memory access.
==2391599==Hint: address points to the zero page.
    #0 0x5aac171 in Item_singlerow_subselect::val_str(String*) /root/mysql-server/sql/item_subselect.cc:1215:53
    #1 0x5807962 in Item::evaluate(THD*, String*) /root/mysql-server/sql/item.cc
    #2 0x58076ff in Item::update_null_value() /root/mysql-server/sql/item.cc:7525:10
    #3 0x5abbead in Item_subselect::is_null() /root/mysql-server/sql/item_subselect.h:134:36
    #4 0x5a751a5 in in_row::find_item(Item*) /root/mysql-server/sql/item_cmpfunc.cc:4357:13
    #5 0x5a7e221 in Item_func_in::val_int() /root/mysql-server/sql/item_cmpfunc.cc:5316:37
    #6 0x57d62eb in Item::val_bool() /root/mysql-server/sql/item.cc:229:14
    #7 0x5853e39 in eval_const_cond(THD*, Item*, bool*) /root/mysql-server/sql/item_func.cc:314:18
    #8 0x6186c49 in remove_eq_conds(THD*, Item*, Item**, Item::cond_result*) /root/mysql-server/sql/sql_optimizer.cc:10464:9
    #9 0x6186a99 in remove_eq_conds(THD*, Item*, Item**, Item::cond_result*) /root/mysql-server/sql/sql_optimizer.cc:10390:11
    #10 0x617fa6a in optimize_cond(THD*, Item**, COND_EQUAL**, mem_root_deque<Table_ref*>*, Item::cond_result*) /root/mysql-server/sql/sql_optimizer.cc:10331:11
    #11 0x617ba22 in JOIN::optimize(bool) /root/mysql-server/sql/sql_optimizer.cc:472:9
    #12 0x636798b in Query_block::optimize(THD*, bool) /root/mysql-server/sql/sql_select.cc:2013:13
    #13 0x648200e in Query_expression::optimize(THD*, TABLE*, bool, bool) /root/mysql-server/sql/sql_union.cc:1006:22
    #14 0x60e7e9f in Table_ref::optimize_derived(THD*) /root/mysql-server/sql/sql_derived.cc:1579:13
    #15 0x617b53d in JOIN::optimize(bool) /root/mysql-server/sql/sql_optimizer.cc:405:17
    #16 0x636798b in Query_block::optimize(THD*, bool) /root/mysql-server/sql/sql_select.cc:2013:13
    #17 0x648200e in Query_expression::optimize(THD*, TABLE*, bool, bool) /root/mysql-server/sql/sql_union.cc:1006:22
    #18 0x636345f in Sql_cmd_dml::execute_inner(THD*) /root/mysql-server/sql/sql_select.cc:1007:13
    #19 0x6361eee in Sql_cmd_dml::execute(THD*) /root/mysql-server/sql/sql_select.cc:793:7
    #20 0x6284862 in mysql_execute_command(THD*, bool) /root/mysql-server/sql/sql_parse.cc:4797:29
    #21 0x6280c81 in dispatch_sql_command(THD*, Parser_state*) /root/mysql-server/sql/sql_parse.cc:5447:19
    #22 0x627c2cf in dispatch_command(THD*, COM_DATA const*, enum_server_command) /root/mysql-server/sql/sql_parse.cc:2112:7
    #23 0x627ef2d in do_command(THD*) /root/mysql-server/sql/sql_parse.cc:1459:18
    #24 0x6606923 in handle_connection(void*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:303:13
    #25 0x8f3b26d in pfs_spawn_thread(void*) /root/mysql-server/storage/perfschema/pfs.cc:3043:3
    #26 0x7ffff7fa3608 in start_thread /build/glibc-SzIz7B/glibc-2.31/nptl/pthread_create.c:477:8
    #27 0x7ffff7677132 in clone /build/glibc-SzIz7B/glibc-2.31/misc/../sysdeps/unix/sysv/linux/x86_64/clone.S:95

AddressSanitizer can not provide additional info.
SUMMARY: AddressSanitizer: SEGV /root/mysql-server/sql/item_subselect.cc:1215:53 in Item_singlerow_subselect::val_str(String*)
Thread T42 (connection) created by T0 here:
    #0 0x567d3ec in pthread_create (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x567d3ec)
    #1 0x8f3afef in pfs_spawn_thread_vc(unsigned int, unsigned int, my_thread_handle*, pthread_attr_t const*, void* (*)(void*), void*) /root/mysql-server/storage/perfschema/pfs.cc:3089:22
    #2 0x6606482 in Per_thread_connection_handler::add_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:420:7
    #3 0x5a453b1 in Connection_handler_manager::process_new_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_manager.cc:260:29
    #4 0x56e93b9 in Connection_acceptor<Mysqld_socket_listener>::connection_event_loop() /root/mysql-server/sql/conn_handler/connection_acceptor.h:65:41
    #5 0x56dc63d in mysqld_main(int, char**) /root/mysql-server/sql/mysqld.cc:8355:27
    #6 0x7ffff757c082 in __libc_start_main /build/glibc-SzIz7B/glibc-2.31/csu/../csu/libc-start.c:308:16

==2391599==ABORTING
*/