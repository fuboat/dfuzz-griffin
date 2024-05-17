CREATE TABLE v0 (v1 TEXT);
SELECT DISTINCT ( ( SELECT 'x' FROM v0 ORDER BY LAST_VALUE ( v1 % 1 ) OVER ( PARTITION BY NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , x ORDER BY v1 ) DESC ) ) FROM ( SELECT 1.000000 AS x UNION SELECT 1 ORDER BY 1 , x , x ) AS x WHERE v1 = v1 + 1 ;

/*
2023-08-15T08:49:18Z UTC - mysqld got signal 11 ;
Most likely, you have hit a bug, but this error can also be caused by malfunctioning hardware.
BuildID[sha1]=d7ac26659c7ee3beb3659532a6c0d8c5618533a9
Thread pointer: 0x7fff64000fc0
Attempting backtrace. You can use the following information to find out
where mysqld died. If you see no messages after this, something went
terribly wrong...
stack_bottom = 7fffcc510c10 thread_stack 0x100000
/usr/sbin/mysqld(my_print_stacktrace(unsigned char const*, unsigned long)+0x41) [0x2158f91]
/usr/sbin/mysqld(print_fatal_signal(int)+0x2a2) [0xff5d92]
/usr/sbin/mysqld(handle_fatal_signal+0xa5) [0xff5f45]
/lib64/libpthread.so.0(+0x12d40) [0x7ffff7bc0d40]
/usr/sbin/mysqld(my_charset_bin+0) [0x3f3c720]

Trying to get some variables.
Some pointers may be invalid and cause the dump to abort.
Query (7fff642b3180): SELECT DISTINCT ( ( SELECT 'x' FROM v0 ORDER BY LAST_VALUE ( v1 % 1 ) OVER ( PARTITION BY NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , NULL , x ORDER BY v1 ) DESC ) ) FROM ( SELECT 1.000000 AS x UNION SELECT 1 ORDER BY 1 , x , x ) AS x WHERE v1 = v1 + 1
Connection ID (thread ID): 8
Status: NOT_KILLED

The manual page at http://dev.mysql.com/doc/mysql/en/crashing.html contains
information that should help you find out what is causing the crash.
*/

/*
=================================================================
==2395562==ERROR: AddressSanitizer: heap-buffer-overflow on address 0x60c00017a0b8 at pc 0x000006333475 bp 0x7fffc650d530 sp 0x7fffc650d528
WRITE of size 8 at 0x60c00017a0b8 thread T42 (connection)
    #0 0x6333474 in find_order_in_list(THD*, Bounds_checked_array<Item*>, Table_ref*, ORDER*, mem_root_deque<Item*>*, bool, bool) /root/mysql-server/sql/sql_resolver.cc:4170:22
    #1 0x5be5997 in Window::resolve_window_ordering(THD*, Bounds_checked_array<Item*>, Table_ref*, mem_root_deque<Item*>*, ORDER*, bool) /root/mysql-server/sql/window.cc:691:9
    #2 0x5be8877 in Window::setup_windows1(THD*, Query_block*, Bounds_checked_array<Item*>, Table_ref*, mem_root_deque<Item*>*, List<Window>*) /root/mysql-server/sql/window.cc:1112:11
    #3 0x6317632 in Query_block::prepare(THD*, mem_root_deque<Item*>*) /root/mysql-server/sql/sql_resolver.cc:407:7
    #4 0x6480f47 in Query_expression::prepare(THD*, Query_result*, mem_root_deque<Item*>*, unsigned long long, unsigned long long) /root/mysql-server/sql/sql_union.cc:753:13
    #5 0x5aa53d1 in Item_subselect::fix_fields(THD*, Item**) /root/mysql-server/sql/item_subselect.cc:601:21
    #6 0x5aa4d79 in Item_singlerow_subselect::fix_fields(THD*, Item**) /root/mysql-server/sql/item_subselect.cc:334:23
    #7 0x5ffcbce in setup_fields(THD*, unsigned long, bool, bool, bool, mem_root_deque<Item*> const*, mem_root_deque<Item*>*, Bounds_checked_array<Item*>) /root/mysql-server/sql/sql_base.cc:9077:32
    #8 0x6316cea in Query_block::prepare(THD*, mem_root_deque<Item*>*) /root/mysql-server/sql/sql_resolver.cc:279:7
    #9 0x63615d3 in Sql_cmd_select::prepare_inner(THD*) /root/mysql-server/sql/sql_select.cc:650:17
    #10 0x6360cde in Sql_cmd_dml::prepare(THD*) /root/mysql-server/sql/sql_select.cc:566:9
    #11 0x6361c1c in Sql_cmd_dml::execute(THD*) /root/mysql-server/sql/sql_select.cc:718:9
    #12 0x6284862 in mysql_execute_command(THD*, bool) /root/mysql-server/sql/sql_parse.cc:4797:29
    #13 0x6280c81 in dispatch_sql_command(THD*, Parser_state*) /root/mysql-server/sql/sql_parse.cc:5447:19
    #14 0x627c2cf in dispatch_command(THD*, COM_DATA const*, enum_server_command) /root/mysql-server/sql/sql_parse.cc:2112:7
    #15 0x627ef2d in do_command(THD*) /root/mysql-server/sql/sql_parse.cc:1459:18
    #16 0x6606923 in handle_connection(void*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:303:13
    #17 0x8f3b26d in pfs_spawn_thread(void*) /root/mysql-server/storage/perfschema/pfs.cc:3043:3
    #18 0x7ffff7fa3608 in start_thread /build/glibc-SzIz7B/glibc-2.31/nptl/pthread_create.c:477:8
    #19 0x7ffff7677132 in clone /build/glibc-SzIz7B/glibc-2.31/misc/../sysdeps/unix/sysv/linux/x86_64/clone.S:95

0x60c00017a0b8 is located 0 bytes to the right of 120-byte region [0x60c00017a040,0x60c00017a0b8)
allocated by thread T42 (connection) here:
    #0 0x5692ced in malloc (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x5692ced)
    #1 0x7fcbfc0 in void* my_raw_malloc<&(redirecting_allocator(unsigned long, int))>(unsigned long, int) /root/mysql-server/mysys/my_malloc.cc:322:11
    #2 0x7fcb77e in void* my_internal_malloc<&(redirecting_allocator(unsigned long, int))>(unsigned int, unsigned long, int) /root/mysql-server/mysys/my_malloc.cc:372:28
    #3 0x7fbdc7d in MEM_ROOT::AllocBlock(unsigned long, unsigned long) /root/mysql-server/mysys/my_alloc.cc:89:7
    #4 0x7fbdd60 in MEM_ROOT::AllocSlow(unsigned long) /root/mysql-server/mysys/my_alloc.cc:122:9
    #5 0x614c420 in Query_block::setup_base_ref_items(THD*) /root/mysql-server/sql/sql_lex.cc:2656:46
    #6 0x6316c8c in Query_block::prepare(THD*, mem_root_deque<Item*>*) /root/mysql-server/sql/sql_resolver.cc:277:7
    #7 0x6480f47 in Query_expression::prepare(THD*, Query_result*, mem_root_deque<Item*>*, unsigned long long, unsigned long long) /root/mysql-server/sql/sql_union.cc:753:13
    #8 0x5aa53d1 in Item_subselect::fix_fields(THD*, Item**) /root/mysql-server/sql/item_subselect.cc:601:21
    #9 0x5aa4d79 in Item_singlerow_subselect::fix_fields(THD*, Item**) /root/mysql-server/sql/item_subselect.cc:334:23
    #10 0x5ffcbce in setup_fields(THD*, unsigned long, bool, bool, bool, mem_root_deque<Item*> const*, mem_root_deque<Item*>*, Bounds_checked_array<Item*>) /root/mysql-server/sql/sql_base.cc:9077:32
    #11 0x6316cea in Query_block::prepare(THD*, mem_root_deque<Item*>*) /root/mysql-server/sql/sql_resolver.cc:279:7
    #12 0x63615d3 in Sql_cmd_select::prepare_inner(THD*) /root/mysql-server/sql/sql_select.cc:650:17
    #13 0x6360cde in Sql_cmd_dml::prepare(THD*) /root/mysql-server/sql/sql_select.cc:566:9
    #14 0x6361c1c in Sql_cmd_dml::execute(THD*) /root/mysql-server/sql/sql_select.cc:718:9
    #15 0x6284862 in mysql_execute_command(THD*, bool) /root/mysql-server/sql/sql_parse.cc:4797:29
    #16 0x6280c81 in dispatch_sql_command(THD*, Parser_state*) /root/mysql-server/sql/sql_parse.cc:5447:19
    #17 0x627c2cf in dispatch_command(THD*, COM_DATA const*, enum_server_command) /root/mysql-server/sql/sql_parse.cc:2112:7
    #18 0x627ef2d in do_command(THD*) /root/mysql-server/sql/sql_parse.cc:1459:18
    #19 0x6606923 in handle_connection(void*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:303:13
    #20 0x8f3b26d in pfs_spawn_thread(void*) /root/mysql-server/storage/perfschema/pfs.cc:3043:3
    #21 0x7ffff7fa3608 in start_thread /build/glibc-SzIz7B/glibc-2.31/nptl/pthread_create.c:477:8

Thread T42 (connection) created by T0 here:
    #0 0x567d3ec in pthread_create (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x567d3ec)
    #1 0x8f3afef in pfs_spawn_thread_vc(unsigned int, unsigned int, my_thread_handle*, pthread_attr_t const*, void* (*)(void*), void*) /root/mysql-server/storage/perfschema/pfs.cc:3089:22
    #2 0x6606482 in Per_thread_connection_handler::add_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:420:7
    #3 0x5a453b1 in Connection_handler_manager::process_new_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_manager.cc:260:29
    #4 0x56e93b9 in Connection_acceptor<Mysqld_socket_listener>::connection_event_loop() /root/mysql-server/sql/conn_handler/connection_acceptor.h:65:41
    #5 0x56dc63d in mysqld_main(int, char**) /root/mysql-server/sql/mysqld.cc:8355:27
    #6 0x7ffff757c082 in __libc_start_main /build/glibc-SzIz7B/glibc-2.31/csu/../csu/libc-start.c:308:16

SUMMARY: AddressSanitizer: heap-buffer-overflow /root/mysql-server/sql/sql_resolver.cc:4170:22 in find_order_in_list(THD*, Bounds_checked_array<Item*>, Table_ref*, ORDER*, mem_root_deque<Item*>*, bool, bool)
Shadow bytes around the buggy address:
  0x0c18800273c0: fd fd fd fd fd fd fd fd fd fd fd fd fd fd fd fa
  0x0c18800273d0: fa fa fa fa fa fa fa fa 00 00 00 00 00 00 00 00
  0x0c18800273e0: 00 00 00 00 00 00 00 fa fa fa fa fa fa fa fa fa
  0x0c18800273f0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fa
  0x0c1880027400: fa fa fa fa fa fa fa fa 00 00 00 00 00 00 00 00
=>0x0c1880027410: 00 00 00 00 00 00 00[fa]fa fa fa fa fa fa fa fa
  0x0c1880027420: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c1880027430: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c1880027440: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c1880027450: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c1880027460: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
Shadow byte legend (one shadow byte represents 8 application bytes):
  Addressable:           00
  Partially addressable: 01 02 03 04 05 06 07 
  Heap left redzone:       fa
  Freed heap region:       fd
  Stack left redzone:      f1
  Stack mid redzone:       f2
  Stack right redzone:     f3
  Stack after return:      f5
  Stack use after scope:   f8
  Global redzone:          f9
  Global init order:       f6
  Poisoned by user:        f7
  Container overflow:      fc
  Array cookie:            ac
  Intra object redzone:    bb
  ASan internal:           fe
  Left alloca redzone:     ca
  Right alloca redzone:    cb
  Shadow gap:              cc
==2395562==ABORTING
*/