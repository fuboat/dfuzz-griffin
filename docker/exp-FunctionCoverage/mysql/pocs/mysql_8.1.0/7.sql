EXPLAIN ANALYZE WITH RECURSIVE cte ( n ) AS ( WITH RECURSIVE x ( x ) AS ( SELECT 1 UNION ALL SELECT x + 1 FROM x WHERE x < 1 ) SELECT * FROM x WHERE x NOT IN ( SELECT x = ( SELECT x FROM x WHERE ( 'x' ) ) FROM ( SELECT 1.000000 ^ 1 AS x GROUP BY 'x' , 'x' , 'x' , 'x' , 1 , 1 HAVING x ORDER BY 1 + 1 , 'x' ) AS x ) UNION SELECT FALSE <= 1 BETWEEN 1 AND 1 ) SELECT * FROM cte ; 

/*
2023-08-15T08:47:58Z UTC - mysqld got signal 11 ;
Most likely, you have hit a bug, but this error can also be caused by malfunctioning hardware.
BuildID[sha1]=d7ac26659c7ee3beb3659532a6c0d8c5618533a9
Thread pointer: 0x7fff6c000fc0
Attempting backtrace. You can use the following information to find out
where mysqld died. If you see no messages after this, something went
terribly wrong...
stack_bottom = 7fffcc510c10 thread_stack 0x100000
/usr/sbin/mysqld(my_print_stacktrace(unsigned char const*, unsigned long)+0x41) [0x2158f91]
/usr/sbin/mysqld(print_fatal_signal(int)+0x2a2) [0xff5d92]
/usr/sbin/mysqld(handle_fatal_signal+0xa5) [0xff5f45]
/lib64/libpthread.so.0(+0x12d40) [0x7ffff7bc0d40]
/usr/sbin/mysqld() [0x13fd218]
/usr/sbin/mysqld(Item_func::walk(bool (Item::*)(unsigned char*), enum_walk, unsigned char*)+0x93) [0x11a7603]
/usr/sbin/mysqld() [0x13fb003]
/usr/sbin/mysqld() [0x13fcf71]
/usr/sbin/mysqld() [0x13fadb8]
/usr/sbin/mysqld() [0x13fcf71]
/usr/sbin/mysqld() [0x13fadb8]
/usr/sbin/mysqld(PrintQueryPlan[abi:cxx11](THD*, THD const*, Query_expression*)+0x142) [0x13fb412]
/usr/sbin/mysqld() [0x12e8392]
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
Query (7fff6c00d480): EXPLAIN ANALYZE WITH RECURSIVE cte ( n ) AS ( WITH RECURSIVE x ( x ) AS ( SELECT 1 UNION ALL SELECT x + 1 FROM x WHERE x < 1 ) SELECT * FROM x WHERE x NOT IN ( SELECT x = ( SELECT x FROM x WHERE ( 'x' ) ) FROM ( SELECT 1.000000 ^ 1 AS x GROUP BY 'x' , 'x' , 'x' , 'x' , 1 , 1 HAVING x ORDER BY 1 + 1 , 'x' ) AS x ) UNION SELECT FALSE <= 1 BETWEEN 1 AND 1 ) SELECT * FROM cte
Connection ID (thread ID): 8
Status: NOT_KILLED

The manual page at http://dev.mysql.com/doc/mysql/en/crashing.html contains
information that should help you find out what is causing the crash.
*/

/*
AddressSanitizer:DEADLYSIGNAL
=================================================================
==2394533==ERROR: AddressSanitizer: SEGV on unknown address 0x000000000373 (pc 0x000005e08edd bp 0x7fffc650d370 sp 0x7fffc650d0c0 T42)
==2394533==The signal is caused by a READ memory access.
==2394533==Hint: address points to the zero page.
    #0 0x5e08edd in GetAccessPathsFromItem(Item*, char const*, std::vector<ExplainChild, std::allocator<ExplainChild> >*)::$_0::operator()(Item*) const /root/mysql-server/sql/join_optimizer/explain_access_path.cc:247:32
    #1 0x5856791 in Item_func::walk(bool (Item::*)(unsigned char*), enum_walk, unsigned char*) /root/mysql-server/sql/item_func.cc:624:17
    #2 0x5e01b67 in GetAccessPathsFromItem(Item*, char const*, std::vector<ExplainChild, std::allocator<ExplainChild> >*) /root/mysql-server/sql/join_optimizer/explain_access_path.cc:224:10
    #3 0x5dfbafa in GetAccessPathsFromSelectList(JOIN*, std::vector<ExplainChild, std::allocator<ExplainChild> >*) /root/mysql-server/sql/join_optimizer/explain_access_path.cc:284:9
    #4 0x5dee288 in ExplainAccessPath(AccessPath const*, AccessPath const*, JOIN*, bool, Json_object*) /root/mysql-server/sql/join_optimizer/explain_access_path.cc:1733:9
    #5 0x5dfb6d8 in AddChildrenToObject(Json_object*, std::vector<ExplainChild, std::allocator<ExplainChild> > const&, JOIN*, bool, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >) /root/mysql-server/sql/join_optimizer/explain_access_path.cc:734:46
    #6 0x5dee158 in ExplainAccessPath(AccessPath const*, AccessPath const*, JOIN*, bool, Json_object*) /root/mysql-server/sql/join_optimizer/explain_access_path.cc:1724:7
    #7 0x5dfb6d8 in AddChildrenToObject(Json_object*, std::vector<ExplainChild, std::allocator<ExplainChild> > const&, JOIN*, bool, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >) /root/mysql-server/sql/join_optimizer/explain_access_path.cc:734:46
    #8 0x5dee158 in ExplainAccessPath(AccessPath const*, AccessPath const*, JOIN*, bool, Json_object*) /root/mysql-server/sql/join_optimizer/explain_access_path.cc:1724:7
    #9 0x5ded126 in ExplainQueryPlan(AccessPath const*, THD::Query_plan const*, JOIN*, bool) /root/mysql-server/sql/join_optimizer/explain_access_path.cc:756:11
    #10 0x5decad5 in PrintQueryPlan[abi:cxx11](THD*, THD const*, Query_expression*) /root/mysql-server/sql/join_optimizer/explain_access_path.cc:1762:7
    #11 0x5e1042f in ExplainIterator(THD*, THD const*, Query_expression*) /root/mysql-server/sql/opt_explain.cc:2126:27
    #12 0x5e12585 in explain_query(THD*, THD const*, Query_expression*) /root/mysql-server/sql/opt_explain.cc:2280:12
    #13 0x63634be in Sql_cmd_dml::execute_inner(THD*) /root/mysql-server/sql/sql_select.cc:1020:9
    #14 0x6361eee in Sql_cmd_dml::execute(THD*) /root/mysql-server/sql/sql_select.cc:793:7
    #15 0x6284862 in mysql_execute_command(THD*, bool) /root/mysql-server/sql/sql_parse.cc:4797:29
    #16 0x6280c81 in dispatch_sql_command(THD*, Parser_state*) /root/mysql-server/sql/sql_parse.cc:5447:19
    #17 0x627c2cf in dispatch_command(THD*, COM_DATA const*, enum_server_command) /root/mysql-server/sql/sql_parse.cc:2112:7
    #18 0x627ef2d in do_command(THD*) /root/mysql-server/sql/sql_parse.cc:1459:18
    #19 0x6606923 in handle_connection(void*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:303:13
    #20 0x8f3b26d in pfs_spawn_thread(void*) /root/mysql-server/storage/perfschema/pfs.cc:3043:3
    #21 0x7ffff7fa3608 in start_thread /build/glibc-SzIz7B/glibc-2.31/nptl/pthread_create.c:477:8
    #22 0x7ffff7677132 in clone /build/glibc-SzIz7B/glibc-2.31/misc/../sysdeps/unix/sysv/linux/x86_64/clone.S:95

AddressSanitizer can not provide additional info.
SUMMARY: AddressSanitizer: SEGV /root/mysql-server/sql/join_optimizer/explain_access_path.cc:247:32 in GetAccessPathsFromItem(Item*, char const*, std::vector<ExplainChild, std::allocator<ExplainChild> >*)::$_0::operator()(Item*) const
Thread T42 (connection) created by T0 here:
    #0 0x567d3ec in pthread_create (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x567d3ec)
    #1 0x8f3afef in pfs_spawn_thread_vc(unsigned int, unsigned int, my_thread_handle*, pthread_attr_t const*, void* (*)(void*), void*) /root/mysql-server/storage/perfschema/pfs.cc:3089:22
    #2 0x6606482 in Per_thread_connection_handler::add_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:420:7
    #3 0x5a453b1 in Connection_handler_manager::process_new_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_manager.cc:260:29
    #4 0x56e93b9 in Connection_acceptor<Mysqld_socket_listener>::connection_event_loop() /root/mysql-server/sql/conn_handler/connection_acceptor.h:65:41
    #5 0x56dc63d in mysqld_main(int, char**) /root/mysql-server/sql/mysqld.cc:8355:27
    #6 0x7ffff757c082 in __libc_start_main /build/glibc-SzIz7B/glibc-2.31/csu/../csu/libc-start.c:308:16

==2394533==ABORTING
*/