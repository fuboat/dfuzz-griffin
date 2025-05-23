SELECT @ x GROUP BY x - 'x' < 1.000000 , 1 , ( SELECT ( 1 + 1 ) UNION SELECT 1 ) , ( SELECT ( SELECT 1 EXCEPT SELECT 1 ) ) HAVING ( WITH RECURSIVE x ( x ) AS ( SELECT x + x + x ) SELECT * FROM x WHERE x % 1.000000 * x BETWEEN 1.000000 * 1.000000 * 1.000000 * 1.000000 AND 1 );

/*
2023-08-15T08:34:40Z UTC - mysqld got signal 11 ;
Most likely, you have hit a bug, but this error can also be caused by malfunctioning hardware.
BuildID[sha1]=d7ac26659c7ee3beb3659532a6c0d8c5618533a9
Thread pointer: 0x7fff7c000fc0
Attempting backtrace. You can use the following information to find out
where mysqld died. If you see no messages after this, something went
terribly wrong...
stack_bottom = 7fffcc510c10 thread_stack 0x100000
/usr/sbin/mysqld(my_print_stacktrace(unsigned char const*, unsigned long)+0x41) [0x2158f91]
/usr/sbin/mysqld(print_fatal_signal(int)+0x2a2) [0xff5d92]
/usr/sbin/mysqld(handle_fatal_signal+0xa5) [0xff5f45]
/lib64/libpthread.so.0(+0x12d40) [0x7ffff7bc0d40]
/usr/sbin/mysqld() [0x13885fd]
/usr/sbin/mysqld(Item_ident::walk(bool (Item::*)(unsigned char*), enum_walk, unsigned char*)+0x4a) [0x112f01a]
/usr/sbin/mysqld(Item_func::walk(bool (Item::*)(unsigned char*), enum_walk, unsigned char*)+0x93) [0x11a7603]
/usr/sbin/mysqld(Item_func::walk(bool (Item::*)(unsigned char*), enum_walk, unsigned char*)+0x93) [0x11a7603]
/usr/sbin/mysqld(copy_field_info(THD*, Item*, Item*)+0xc1) [0x1389561]
/usr/sbin/mysqld(Query_block::clone_expression(THD*, Item*)+0x53) [0x138c2a3]
/usr/sbin/mysqld(Item_func::transform(Item* (Item::*)(unsigned char*), unsigned char*)+0x66) [0x11a77b6]
/usr/sbin/mysqld(Item_func::transform(Item* (Item::*)(unsigned char*), unsigned char*)+0x66) [0x11a77b6]
/usr/sbin/mysqld(Item_func::transform(Item* (Item::*)(unsigned char*), unsigned char*)+0x66) [0x11a77b6]
/usr/sbin/mysqld(Condition_pushdown::replace_columns_in_cond(Item**, bool)+0xab) [0x138b07b]
/usr/sbin/mysqld(Condition_pushdown::make_cond_for_derived()+0x1e5) [0x138c4c5]
/usr/sbin/mysqld(Query_block::push_conditions_to_derived_tables(THD*)+0x141) [0xebef91]
/usr/sbin/mysqld(Query_block::push_conditions_to_derived_tables(THD*)+0x62) [0xebeeb2]
/usr/sbin/mysqld(Query_block::prepare(THD*, mem_root_deque<Item*>*)+0xe7d) [0xed491d]
/usr/sbin/mysqld(Sql_cmd_select::prepare_inner(THD*)+0xe4) [0xedb274]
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
Query (7fff7c24c5b0): SELECT @ x GROUP BY x - 'x' < 1.000000 , 1 , ( SELECT ( 1 + 1 ) UNION SELECT 1 ) , ( SELECT ( SELECT 1 EXCEPT SELECT 1 ) ) HAVING ( WITH RECURSIVE x ( x ) AS ( SELECT x + x + x ) SELECT * FROM x WHERE x % 1.000000 * x BETWEEN 1.000000 * 1.000000 * 1.000000 * 1.000000 AND 1 )
Connection ID (thread ID): 8
Status: NOT_KILLED

The manual page at http://dev.mysql.com/doc/mysql/en/crashing.html contains
information that should help you find out what is causing the crash.
*/

/*
AddressSanitizer:DEADLYSIGNAL
=================================================================
==2388352==ERROR: AddressSanitizer: SEGV on unknown address 0x000000000000 (pc 0x0000060e9806 bp 0x7fffc650e210 sp 0x7fffc650e210 T42)
==2388352==The signal is caused by a READ memory access.
==2388352==Hint: address points to the zero page.
    #0 0x60e9806 in mem_root_deque<copy_field_info(THD*, Item*, Item*)::Field_info>::get(unsigned long) const /root/mysql-server/include/mem_root_deque.h:615:12
    #1 0x60ea237 in copy_field_info(THD*, Item*, Item*)::$_1::operator()(Item*) const /root/mysql-server/sql/sql_derived.cc:549:24
    #2 0x60ea1b1 in auto Item::walk_helper_thunk<copy_field_info(THD*, Item*, Item*)::$_1>(unsigned char*) /root/mysql-server/sql/item.h:2531:12
    #3 0x5810d04 in Item_ident::walk(bool (Item::*)(unsigned char*), enum_walk, unsigned char*) /root/mysql-server/sql/item.h:4173:43
    #4 0x5856791 in Item_func::walk(bool (Item::*)(unsigned char*), enum_walk, unsigned char*) /root/mysql-server/sql/item_func.cc:624:17
    #5 0x5856791 in Item_func::walk(bool (Item::*)(unsigned char*), enum_walk, unsigned char*) /root/mysql-server/sql/item_func.cc:624:17
    #6 0x60e1468 in copy_field_info(THD*, Item*, Item*) /root/mysql-server/sql/sql_derived.cc:545:3
    #7 0x60e1a8a in Query_block::clone_expression(THD*, Item*) /root/mysql-server/sql/sql_derived.cc:760:7
    #8 0x5856b5f in Item_func::transform(Item* (Item::*)(unsigned char*), unsigned char*) /root/mysql-server/sql/item_func.cc:666:22
    #9 0x5856b5f in Item_func::transform(Item* (Item::*)(unsigned char*), unsigned char*) /root/mysql-server/sql/item_func.cc:666:22
    #10 0x5856b5f in Item_func::transform(Item* (Item::*)(unsigned char*), unsigned char*) /root/mysql-server/sql/item_func.cc:666:22
    #11 0x60e6777 in Condition_pushdown::replace_columns_in_cond(Item**, bool) /root/mysql-server/sql/sql_derived.cc
    #12 0x60e455a in Condition_pushdown::make_cond_for_derived() /root/mysql-server/sql/sql_derived.cc:1083:11
    #13 0x6320f39 in Query_block::push_conditions_to_derived_tables(THD*) /root/mysql-server/sql/sql_resolver.cc:611:16
    #14 0x6320ffa in Query_block::push_conditions_to_derived_tables(THD*) /root/mysql-server/sql/sql_resolver.cc:627:15
    #15 0x6320858 in Query_block::apply_local_transforms(THD*, bool) /root/mysql-server/sql/sql_resolver.cc:803:41
    #16 0x6317fcd in Query_block::prepare(THD*, mem_root_deque<Item*>*) /root/mysql-server/sql/sql_resolver.cc:575:9
    #17 0x63615d3 in Sql_cmd_select::prepare_inner(THD*) /root/mysql-server/sql/sql_select.cc:650:17
    #18 0x6360cde in Sql_cmd_dml::prepare(THD*) /root/mysql-server/sql/sql_select.cc:566:9
    #19 0x6361c1c in Sql_cmd_dml::execute(THD*) /root/mysql-server/sql/sql_select.cc:718:9
    #20 0x6284862 in mysql_execute_command(THD*, bool) /root/mysql-server/sql/sql_parse.cc:4797:29
    #21 0x6280c81 in dispatch_sql_command(THD*, Parser_state*) /root/mysql-server/sql/sql_parse.cc:5447:19
    #22 0x627c2cf in dispatch_command(THD*, COM_DATA const*, enum_server_command) /root/mysql-server/sql/sql_parse.cc:2112:7
    #23 0x627ef2d in do_command(THD*) /root/mysql-server/sql/sql_parse.cc:1459:18
    #24 0x6606923 in handle_connection(void*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:303:13
    #25 0x8f3b26d in pfs_spawn_thread(void*) /root/mysql-server/storage/perfschema/pfs.cc:3043:3
    #26 0x7ffff7fa3608 in start_thread /build/glibc-SzIz7B/glibc-2.31/nptl/pthread_create.c:477:8
    #27 0x7ffff7677132 in clone /build/glibc-SzIz7B/glibc-2.31/misc/../sysdeps/unix/sysv/linux/x86_64/clone.S:95

AddressSanitizer can not provide additional info.
SUMMARY: AddressSanitizer: SEGV /root/mysql-server/include/mem_root_deque.h:615:12 in mem_root_deque<copy_field_info(THD*, Item*, Item*)::Field_info>::get(unsigned long) const
Thread T42 (connection) created by T0 here:
    #0 0x567d3ec in pthread_create (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x567d3ec)
    #1 0x8f3afef in pfs_spawn_thread_vc(unsigned int, unsigned int, my_thread_handle*, pthread_attr_t const*, void* (*)(void*), void*) /root/mysql-server/storage/perfschema/pfs.cc:3089:22
    #2 0x6606482 in Per_thread_connection_handler::add_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:420:7
    #3 0x5a453b1 in Connection_handler_manager::process_new_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_manager.cc:260:29
    #4 0x56e93b9 in Connection_acceptor<Mysqld_socket_listener>::connection_event_loop() /root/mysql-server/sql/conn_handler/connection_acceptor.h:65:41
    #5 0x56dc63d in mysqld_main(int, char**) /root/mysql-server/sql/mysqld.cc:8355:27
    #6 0x7ffff757c082 in __libc_start_main /build/glibc-SzIz7B/glibc-2.31/csu/../csu/libc-start.c:308:16

==2388352==ABORTING
*/