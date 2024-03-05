SET optimizer_switch = 'subquery_to_derived=on' ; 
CREATE TABLE v0 ( v1 INT ) ; 
CREATE TABLE v2 ( v3 INT ) ;
INSERT INTO v2 VALUES ( 1 ) , ( ( SELECT v1 FROM v0 WHERE v1 = 'x' AND v1 NOT IN 
( NULL , NULL IN ( 'x' , 'x' , 'x' , 'x' , 'x' , 'x' , 'x' , 'x' , ( SELECT ( 1 + 1 ) UNION SELECT 1 ) ) ) ) IN 
( SELECT v1 FROM v0 WHERE x IN ( WITH RECURSIVE x ( x ) AS ( SELECT NULL UNION SELECT x + 1 FROM x ) 
SELECT ( SELECT DISTINCT x FROM x WHERE ( x , x ) IN ( ( 1 , NULL ) ) ) FROM x WHERE ( WITH x AS ( SELECT 1 FROM x ) 
SELECT 1 WHERE ( x = 1 OR x = 1 ) AND x = 'x' AND ( 1 , 1 ) = 
( SELECT 1 , 1 FROM x WHERE 1 = 1 WINDOW x AS ( PARTITION BY NULL , NULL ORDER BY NULL ASC ) ) AND x = x AND x = x AND x = x AND x = x ) ) ) ) ;

/*
2023-08-15T08:38:29Z UTC - mysqld got signal 11 ;
Most likely, you have hit a bug, but this error can also be caused by malfunctioning hardware.
BuildID[sha1]=d7ac26659c7ee3beb3659532a6c0d8c5618533a9
Thread pointer: 0x7fff74000fc0
Attempting backtrace. You can use the following information to find out
where mysqld died. If you see no messages after this, something went
terribly wrong...
stack_bottom = 7fffcc510c10 thread_stack 0x100000
/usr/sbin/mysqld(my_print_stacktrace(unsigned char const*, unsigned long)+0x41) [0x2158f91]
/usr/sbin/mysqld(print_fatal_signal(int)+0x2a2) [0xff5d92]
/usr/sbin/mysqld(handle_fatal_signal+0xa5) [0xff5f45]
/lib64/libpthread.so.0(+0x12d40) [0x7ffff7bc0d40]
/usr/sbin/mysqld(Item_singlerow_subselect::collect_scalar_subqueries(unsigned char*)+0x150) [0x121cc50]
/usr/sbin/mysqld(Item_subselect::walk(bool (Item::*)(unsigned char*), enum_walk, unsigned char*)+0x4a) [0x120fc5a]
/usr/sbin/mysqld(Item_func::walk(bool (Item::*)(unsigned char*), enum_walk, unsigned char*)+0x93) [0x11a7603]
/usr/sbin/mysqld(Item_cond::walk(bool (Item::*)(unsigned char*), enum_walk, unsigned char*)+0x75) [0x11546c5]
/usr/sbin/mysqld(Query_block::supported_correlated_scalar_subquery(THD*, Item::Css_info*, Item**)+0x4af) [0xecbd6f]
/usr/sbin/mysqld(Query_block::transform_scalar_subqueries_to_join_with_derived(THD*)+0x6f0) [0xed3780]
/usr/sbin/mysqld(Query_block::prepare(THD*, mem_root_deque<Item*>*)+0xe1d) [0xed48bd]
/usr/sbin/mysqld(Query_expression::prepare(THD*, Query_result*, mem_root_deque<Item*>*, unsigned long long, unsigned long long)+0x17d) [0xf5f18d]
/usr/sbin/mysqld(Item_subselect::fix_fields(THD*, Item**)+0x6d) [0x1213ebd]
/usr/sbin/mysqld(Item_exists_subselect::fix_fields(THD*, Item**)+0xd1) [0x1215801]
/usr/sbin/mysqld(Query_block::setup_conds(THD*)+0x7a) [0xebfe0a]
/usr/sbin/mysqld(Query_block::prepare(THD*, mem_root_deque<Item*>*)+0x3b2) [0xed3e52]
/usr/sbin/mysqld(Query_expression::prepare(THD*, Query_result*, mem_root_deque<Item*>*, unsigned long long, unsigned long long)+0x17d) [0xf5f18d]
/usr/sbin/mysqld(Item_subselect::fix_fields(THD*, Item**)+0x6d) [0x1213ebd]
/usr/sbin/mysqld(Item_exists_subselect::fix_fields(THD*, Item**)+0xd1) [0x1215801]
/usr/sbin/mysqld(setup_fields(THD*, unsigned long, bool, bool, bool, mem_root_deque<Item*> const*, mem_root_deque<Item*>*, Bounds_checked_array<Item*>)+0x21a) [0xdd9e6a]
/usr/sbin/mysqld(Sql_cmd_insert_base::prepare_inner(THD*)+0x350) [0x139c5f0]
/usr/sbin/mysqld(Sql_cmd_dml::prepare(THD*)+0x24e) [0xedb65e]
/usr/sbin/mysqld(Sql_cmd_dml::execute(THD*)+0xfc) [0xee722c]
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
Query (7fff742c9310): INSERT INTO v2 VALUES ( 1 ) , ( ( SELECT v1 FROM v0 WHERE v1 = 'x' AND v1 NOT IN  ( NULL , NULL IN ( 'x' , 'x' , 'x' , 'x' , 'x' , 'x' , 'x' , 'x' , ( SELECT ( 1 + 1 ) UNION SELECT 1 ) ) ) ) IN  ( SELECT v1 FROM v0 WHERE x IN ( WITH RECURSIVE x ( x ) AS ( SELECT NULL UNION SELECT x + 1 FROM x )  SELECT ( SELECT DISTINCT x FROM x WHERE ( x , x ) IN ( ( 1 , NULL ) ) ) FROM x WHERE ( WITH x AS ( SELECT 1 FROM x )  SELECT 1 WHERE ( x = 1 OR x = 1 ) AND x = 'x' AND ( 1 , 1 ) =  ( SELECT 1 , 1 FROM x WHERE 1 = 1 WINDOW x AS ( PARTITION BY NULL , NULL ORDER BY NULL ASC ) ) AND x = x AND x = x AND x = x AND x = x ) ) ) )
Connection ID (thread ID): 8
Status: NOT_KILLED

The manual page at http://dev.mysql.com/doc/mysql/en/crashing.html contains
information that should help you find out what is causing the crash.
*/

/*
AddressSanitizer:DEADLYSIGNAL
=================================================================
==2392317==ERROR: AddressSanitizer: SEGV on unknown address 0x0000000000ac (pc 0x0000057e700c bp 0x7fffc650c390 sp 0x7fffc650c390 T42)
==2392317==The signal is caused by a READ memory access.
==2392317==Hint: address points to the zero page.
    #0 0x57e700c in Item::has_aggregation() const /root/mysql-server/sql/item.h:3318:41
    #1 0x5ab6915 in Item_singlerow_subselect::collect_scalar_subqueries(unsigned char*) /root/mysql-server/sql/item_subselect.cc:2968:12
    #2 0x5aa7c88 in Item_subselect::walk(bool (Item::*)(unsigned char*), enum_walk, unsigned char*) /root/mysql-server/sql/item_subselect.cc:634:37
    #3 0x5856791 in Item_func::walk(bool (Item::*)(unsigned char*), enum_walk, unsigned char*) /root/mysql-server/sql/item_func.cc:624:17
    #4 0x5a81970 in Item_cond::walk(bool (Item::*)(unsigned char*), enum_walk, unsigned char*) /root/mysql-server/sql/item_cmpfunc.cc:5729:15
    #5 0x63421d1 in Query_block::supported_correlated_scalar_subquery(THD*, Item::Css_info*, Item**) /root/mysql-server/sql/sql_resolver.cc:7159:21
    #6 0x631d913 in Query_block::transform_scalar_subqueries_to_join_with_derived(THD*) /root/mysql-server/sql/sql_resolver.cc:7430:19
    #7 0x63177d7 in Query_block::prepare(THD*, mem_root_deque<Item*>*) /root/mysql-server/sql/sql_resolver.cc:454:7
    #8 0x6480f47 in Query_expression::prepare(THD*, Query_result*, mem_root_deque<Item*>*, unsigned long long, unsigned long long) /root/mysql-server/sql/sql_union.cc:753:13
    #9 0x5aa53d1 in Item_subselect::fix_fields(THD*, Item**) /root/mysql-server/sql/item_subselect.cc:601:21
    #10 0x5ab4ed6 in Item_exists_subselect::fix_fields(THD*, Item**) /root/mysql-server/sql/item_subselect.cc:2667:23
    #11 0x631a078 in Query_block::setup_conds(THD*) /root/mysql-server/sql/sql_resolver.cc:1407:24
    #12 0x6316e08 in Query_block::prepare(THD*, mem_root_deque<Item*>*) /root/mysql-server/sql/sql_resolver.cc:296:7
    #13 0x6480f47 in Query_expression::prepare(THD*, Query_result*, mem_root_deque<Item*>*, unsigned long long, unsigned long long) /root/mysql-server/sql/sql_union.cc:753:13
    #14 0x5aa53d1 in Item_subselect::fix_fields(THD*, Item**) /root/mysql-server/sql/item_subselect.cc:601:21
    #15 0x5ab4ed6 in Item_exists_subselect::fix_fields(THD*, Item**) /root/mysql-server/sql/item_subselect.cc:2667:23
    #16 0x5ffcbce in setup_fields(THD*, unsigned long, bool, bool, bool, mem_root_deque<Item*> const*, mem_root_deque<Item*>*, Bounds_checked_array<Item*>) /root/mysql-server/sql/sql_base.cc:9077:32
    #17 0x6131ae7 in Sql_cmd_insert_base::prepare_inner(THD*) /root/mysql-server/sql/sql_insert.cc:1161:9
    #18 0x6360cde in Sql_cmd_dml::prepare(THD*) /root/mysql-server/sql/sql_select.cc:566:9
    #19 0x6361c1c in Sql_cmd_dml::execute(THD*) /root/mysql-server/sql/sql_select.cc:718:9
    #20 0x6284f6f in mysql_execute_command(THD*, bool) /root/mysql-server/sql/sql_parse.cc:3736:29
    #21 0x6280c81 in dispatch_sql_command(THD*, Parser_state*) /root/mysql-server/sql/sql_parse.cc:5447:19
    #22 0x627c2cf in dispatch_command(THD*, COM_DATA const*, enum_server_command) /root/mysql-server/sql/sql_parse.cc:2112:7
    #23 0x627ef2d in do_command(THD*) /root/mysql-server/sql/sql_parse.cc:1459:18
    #24 0x6606923 in handle_connection(void*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:303:13
    #25 0x8f3b26d in pfs_spawn_thread(void*) /root/mysql-server/storage/perfschema/pfs.cc:3043:3
    #26 0x7ffff7fa3608 in start_thread /build/glibc-SzIz7B/glibc-2.31/nptl/pthread_create.c:477:8
    #27 0x7ffff7677132 in clone /build/glibc-SzIz7B/glibc-2.31/misc/../sysdeps/unix/sysv/linux/x86_64/clone.S:95

AddressSanitizer can not provide additional info.
SUMMARY: AddressSanitizer: SEGV /root/mysql-server/sql/item.h:3318:41 in Item::has_aggregation() const
Thread T42 (connection) created by T0 here:
    #0 0x567d3ec in pthread_create (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x567d3ec)
    #1 0x8f3afef in pfs_spawn_thread_vc(unsigned int, unsigned int, my_thread_handle*, pthread_attr_t const*, void* (*)(void*), void*) /root/mysql-server/storage/perfschema/pfs.cc:3089:22
    #2 0x6606482 in Per_thread_connection_handler::add_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:420:7
    #3 0x5a453b1 in Connection_handler_manager::process_new_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_manager.cc:260:29
    #4 0x56e93b9 in Connection_acceptor<Mysqld_socket_listener>::connection_event_loop() /root/mysql-server/sql/conn_handler/connection_acceptor.h:65:41
    #5 0x56dc63d in mysqld_main(int, char**) /root/mysql-server/sql/mysqld.cc:8355:27
    #6 0x7ffff757c082 in __libc_start_main /build/glibc-SzIz7B/glibc-2.31/csu/../csu/libc-start.c:308:16

==2392317==ABORTING
*/