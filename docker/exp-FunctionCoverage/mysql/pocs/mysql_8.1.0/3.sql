SELECT NAME , SPACE_TYPE , 1 BETWEEN 1 % ( NULL < NULL ) AND ( WITH RECURSIVE x ( x ) AS ( SELECT 1.000000 ) SELECT x FROM x WHERE STATE > 1 GROUP BY x LIMIT 1 ) FROM INFORMATION_SCHEMA . INNODB_TABLESPACES WHERE SPACE_TYPE = 'x' ORDER BY NAME;

/*
2023-08-15T08:36:34Z UTC - mysqld got signal 11 ;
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
/usr/sbin/mysqld(Item_field::used_tables() const+0x19) [0x11309e9]
/usr/sbin/mysqld(Item_func::update_used_tables()+0x74) [0x11a7874]
/usr/sbin/mysqld(Query_block::update_used_tables()+0xe1) [0xebf0a1]
/usr/sbin/mysqld(JOIN::destroy()+0x3b8) [0xee6588]
/usr/sbin/mysqld(Query_block::cleanup(bool)+0x75) [0xf5d225]
/usr/sbin/mysqld(Query_expression::cleanup(bool)+0x9c) [0xf5c65c]
/usr/sbin/mysqld(Query_block::cleanup(bool)+0x5b) [0xf5d20b]
/usr/sbin/mysqld(Query_expression::cleanup(bool)+0x9c) [0xf5c65c]
/usr/sbin/mysqld(mysql_execute_command(THD*, bool)+0xb9e) [0xe8306e]
/usr/sbin/mysqld(dispatch_sql_command(THD*, Parser_state*)+0x51b) [0xe8696b]
/usr/sbin/mysqld(dispatch_command(THD*, COM_DATA const*, enum_server_command)+0xe5e) [0xe87dbe]
/usr/sbin/mysqld(do_command(THD*)+0x15b) [0xe89d6b]
/usr/sbin/mysqld() [0xfe5fa8]
/usr/sbin/mysqld() [0x286ec74]
/lib64/libpthread.so.0(+0x81da) [0x7ffff7bb61da]
/lib64/libc.so.6(clone+0x43) [0x7ffff6165e73]

Trying to get some variables.
Some pointers may be invalid and cause the dump to abort.
Query (7fff6000d480): SELECT NAME , SPACE_TYPE , 1 BETWEEN 1 % ( NULL < NULL ) AND ( WITH RECURSIVE x ( x ) AS ( SELECT 1.000000 ) SELECT x FROM x WHERE STATE > 1 GROUP BY x LIMIT 1 ) FROM INFORMATION_SCHEMA . INNODB_TABLESPACES WHERE SPACE_TYPE = 'x' ORDER BY NAME
Connection ID (thread ID): 8
Status: NOT_KILLED

The manual page at http://dev.mysql.com/doc/mysql/en/crashing.html contains
information that should help you find out what is causing the crash.
*/

/*
AddressSanitizer:DEADLYSIGNAL
=================================================================
==2390724==ERROR: AddressSanitizer: SEGV on unknown address 0x00000000086f (pc 0x0000057ece39 bp 0x7fffc650ed50 sp 0x7fffc650ed50 T42)
==2390724==The signal is caused by a READ memory access.
==2390724==Hint: address points to the zero page.
    #0 0x57ece39 in Item_field::used_tables() const /root/mysql-server/sql/item.cc:3249:25
    #1 0x58572b1 in Item_func::update_used_tables() /root/mysql-server/sql/item_func.cc:724:35
    #2 0x6324421 in Query_block::update_used_tables() /root/mysql-server/sql/sql_resolver.cc:831:46
    #3 0x6366a11 in JOIN::destroy() /root/mysql-server/sql/sql_select.cc:1964:38
    #4 0x64884f2 in Query_block::cleanup(bool) /root/mysql-server/sql/sql_union.cc:2067:13
    #5 0x6487949 in Query_expression::cleanup(bool) /root/mysql-server/sql/sql_union.cc:1850:9
    #6 0x648860a in Query_block::cleanup(bool) /root/mysql-server/sql/sql_union.cc:2086:9
    #7 0x6487949 in Query_expression::cleanup(bool) /root/mysql-server/sql/sql_union.cc:1850:9
    #8 0x5c48f4b in LEX::cleanup(bool) /root/mysql-server/sql/sql_lex.h:4093:11
    #9 0x6284b3f in mysql_execute_command(THD*, bool) /root/mysql-server/sql/sql_parse.cc:5017:8
    #10 0x6280c81 in dispatch_sql_command(THD*, Parser_state*) /root/mysql-server/sql/sql_parse.cc:5447:19
    #11 0x627c2cf in dispatch_command(THD*, COM_DATA const*, enum_server_command) /root/mysql-server/sql/sql_parse.cc:2112:7
    #12 0x627ef2d in do_command(THD*) /root/mysql-server/sql/sql_parse.cc:1459:18
    #13 0x6606923 in handle_connection(void*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:303:13
    #14 0x8f3b26d in pfs_spawn_thread(void*) /root/mysql-server/storage/perfschema/pfs.cc:3043:3
    #15 0x7ffff7fa3608 in start_thread /build/glibc-SzIz7B/glibc-2.31/nptl/pthread_create.c:477:8
    #16 0x7ffff7677132 in clone /build/glibc-SzIz7B/glibc-2.31/misc/../sysdeps/unix/sysv/linux/x86_64/clone.S:95

AddressSanitizer can not provide additional info.
SUMMARY: AddressSanitizer: SEGV /root/mysql-server/sql/item.cc:3249:25 in Item_field::used_tables() const
Thread T42 (connection) created by T0 here:
    #0 0x567d3ec in pthread_create (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x567d3ec)
    #1 0x8f3afef in pfs_spawn_thread_vc(unsigned int, unsigned int, my_thread_handle*, pthread_attr_t const*, void* (*)(void*), void*) /root/mysql-server/storage/perfschema/pfs.cc:3089:22
    #2 0x6606482 in Per_thread_connection_handler::add_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:420:7
    #3 0x5a453b1 in Connection_handler_manager::process_new_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_manager.cc:260:29
    #4 0x56e93b9 in Connection_acceptor<Mysqld_socket_listener>::connection_event_loop() /root/mysql-server/sql/conn_handler/connection_acceptor.h:65:41
    #5 0x56dc63d in mysqld_main(int, char**) /root/mysql-server/sql/mysqld.cc:8355:27
    #6 0x7ffff757c082 in __libc_start_main /build/glibc-SzIz7B/glibc-2.31/csu/../csu/libc-start.c:308:16

==2390724==ABORTING
*/