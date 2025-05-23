create table t1 (id text, val text);
ANALYZE TABLE t1 UPDATE HISTOGRAM ON id USING DATA '{"buckets": [[4, 0.25], [12, 0.5], [23, 0.625], [52, 0.75]], "null-values": 0.25, "collation-id": 8, "sampling-rate": 1.0, "histogram-type": "singleton", "number-of-buckets-specified": 4}';

/*
2023-08-15T08:50:42Z UTC - mysqld got signal 11 ;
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
/usr/sbin/mysqld(free_blob_buffers_and_reset(TABLE*, unsigned int)+0x77) [0xf91e37]
/usr/sbin/mysqld(close_thread_table(THD*, TABLE**)+0xfb) [0xdddecb]
/usr/sbin/mysqld(close_thread_tables(THD*)+0x2bb) [0xdde1eb]
/usr/sbin/mysqld(Sql_cmd_analyze_table::handle_histogram_command_inner(THD*, Table_ref*, std::map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, histograms::Message, std::less<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, Stateless_allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, histograms::Message>, histograms::Histogram_psi_key_alloc, My_free_functor> >&)+0x55e) [0x1374a8e]
/usr/sbin/mysqld(Sql_cmd_analyze_table::handle_histogram_command(THD*, Table_ref*)+0x5a) [0x137828a]
/usr/sbin/mysqld(Sql_cmd_analyze_table::execute(THD*)+0xee) [0x137840e]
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
Query (7fff602ca9f0): ANALYZE TABLE t1 UPDATE HISTOGRAM ON id USING DATA '{"buckets": [[4, 0.25], [12, 0.5], [23, 0.625], [52, 0.75]], "null-values": 0.25, "collation-id": 8, "sampling-rate": 1.0, "histogram-type": "singleton", "number-of-buckets-specified": 4}'
Connection ID (thread ID): 8
Status: NOT_KILLED

The manual page at http://dev.mysql.com/doc/mysql/en/crashing.html contains
information that should help you find out what is causing the crash.
*/

/*
==2397004==ERROR: AddressSanitizer: heap-buffer-overflow on address 0x606000b69ff8 at pc 0x000006513dbf bp 0x7fffc650f030 sp 0x7fffc650f028
READ of size 4 at 0x606000b69ff8 thread T42 (connection)
    #0 0x6513dbe in free_blob_buffers_and_reset(TABLE*, unsigned int) /root/mysql-server/sql/table.cc:3395:61
    #1 0x5fe3fe7 in close_thread_table(THD*, TABLE**) /root/mysql-server/sql/sql_base.cc:1787:5
    #2 0x5fe41ea in close_open_tables(THD*) /root/mysql-server/sql/sql_base.cc:1447:28
    #3 0x5fc0264 in Scope_guard<Sql_cmd_analyze_table::handle_histogram_command_inner(THD*, Table_ref*, std::map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, histograms::Message, std::less<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, Stateless_allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, histograms::Message>, histograms::Histogram_psi_key_alloc, My_free_functor> >&)::$_1>::~Scope_guard() /root/mysql-server/include/scope_guard.h:41:7
    #4 0x5fbe97c in Sql_cmd_analyze_table::handle_histogram_command_inner(THD*, Table_ref*, std::map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, histograms::Message, std::less<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, Stateless_allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, histograms::Message>, histograms::Histogram_psi_key_alloc, My_free_functor> >&) /root/mysql-server/sql/sql_admin.cc:1906:1
    #5 0x5fc03df in Sql_cmd_analyze_table::handle_histogram_command(THD*, Table_ref*) /root/mysql-server/sql/sql_admin.cc:1911:3
    #6 0x5fc064d in Sql_cmd_analyze_table::execute(THD*) /root/mysql-server/sql/sql_admin.cc:1933:11
    #7 0x6284862 in mysql_execute_command(THD*, bool) /root/mysql-server/sql/sql_parse.cc:4797:29
    #8 0x6280c81 in dispatch_sql_command(THD*, Parser_state*) /root/mysql-server/sql/sql_parse.cc:5447:19
    #9 0x627c2cf in dispatch_command(THD*, COM_DATA const*, enum_server_command) /root/mysql-server/sql/sql_parse.cc:2112:7
    #10 0x627ef2d in do_command(THD*) /root/mysql-server/sql/sql_parse.cc:1459:18
    #11 0x6606923 in handle_connection(void*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:303:13
    #12 0x8f3b26d in pfs_spawn_thread(void*) /root/mysql-server/storage/perfschema/pfs.cc:3043:3
    #13 0x7ffff7fa3608 in start_thread /build/glibc-SzIz7B/glibc-2.31/nptl/pthread_create.c:477:8
    #14 0x7ffff7677132 in clone /build/glibc-SzIz7B/glibc-2.31/misc/../sysdeps/unix/sysv/linux/x86_64/clone.S:95

0x606000b69ff8 is located 0 bytes to the right of 56-byte region [0x606000b69fc0,0x606000b69ff8)
allocated by thread T42 (connection) here:
    #0 0x5692ced in malloc (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x5692ced)
    #1 0x7fcbfc0 in void* my_raw_malloc<&(redirecting_allocator(unsigned long, int))>(unsigned long, int) /root/mysql-server/mysys/my_malloc.cc:322:11
    #2 0x7fcb77e in void* my_internal_malloc<&(redirecting_allocator(unsigned long, int))>(unsigned int, unsigned long, int) /root/mysql-server/mysys/my_malloc.cc:372:28
    #3 0x7fbdc7d in MEM_ROOT::AllocBlock(unsigned long, unsigned long) /root/mysql-server/mysys/my_alloc.cc:89:7
    #4 0x7fbdd60 in MEM_ROOT::AllocSlow(unsigned long) /root/mysql-server/mysys/my_alloc.cc:122:9
    #5 0x5a0376c in prepare_share(THD*, TABLE_SHARE*, dd::Table const*) /root/mysql-server/sql/dd_table_share.cc:507:62
    #6 0x59fb3e5 in open_table_def(THD*, TABLE_SHARE*, dd::Table const&) /root/mysql-server/sql/dd_table_share.cc:2304:23
    #7 0x5fdefc2 in get_table_share(THD*, char const*, char const*, char const*, unsigned long, bool, bool) /root/mysql-server/sql/sql_base.cc:830:24
    #8 0x5feb49c in get_table_share_with_discover(THD*, Table_ref*, char const*, unsigned long, bool, int*) /root/mysql-server/sql/sql_base.cc:922:11
    #9 0x5fe82b7 in open_table(THD*, Table_ref*, Open_table_context*) /root/mysql-server/sql/sql_base.cc:3247:17
    #10 0x5ff1f1b in open_and_process_table(THD*, LEX*, Table_ref*, unsigned int*, Prelocking_strategy*, bool, Open_table_context*) /root/mysql-server/sql/sql_base.cc:5090:15
    #11 0x5ff0850 in open_tables(THD*, Table_ref**, unsigned int*, unsigned int, Prelocking_strategy*) /root/mysql-server/sql/sql_base.cc:5912:15
    #12 0x5ff51a1 in open_and_lock_tables(THD*, Table_ref*, unsigned int, Prelocking_strategy*) /root/mysql-server/sql/sql_base.cc:6644:7
    #13 0x57178f6 in open_and_lock_tables(THD*, Table_ref*, unsigned int) /root/mysql-server/sql/sql_base.h:468:10
    #14 0x5fbf018 in open_table_and_lock_histograms(THD*, Table_ref*, std::map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, histograms::Message, std::less<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, Stateless_allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, histograms::Message>, histograms::Histogram_psi_key_alloc, My_free_functor> >&) /root/mysql-server/sql/sql_admin.cc:1795:7
    #15 0x5fbe82d in Sql_cmd_analyze_table::handle_histogram_command_inner(THD*, Table_ref*, std::map<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, histograms::Message, std::less<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, Stateless_allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, histograms::Message>, histograms::Histogram_psi_key_alloc, My_free_functor> >&) /root/mysql-server/sql/sql_admin.cc:1866:7
    #16 0x5fc03df in Sql_cmd_analyze_table::handle_histogram_command(THD*, Table_ref*) /root/mysql-server/sql/sql_admin.cc:1911:3
    #17 0x5fc064d in Sql_cmd_analyze_table::execute(THD*) /root/mysql-server/sql/sql_admin.cc:1933:11
    #18 0x6284862 in mysql_execute_command(THD*, bool) /root/mysql-server/sql/sql_parse.cc:4797:29
    #19 0x6280c81 in dispatch_sql_command(THD*, Parser_state*) /root/mysql-server/sql/sql_parse.cc:5447:19
    #20 0x627c2cf in dispatch_command(THD*, COM_DATA const*, enum_server_command) /root/mysql-server/sql/sql_parse.cc:2112:7
    #21 0x627ef2d in do_command(THD*) /root/mysql-server/sql/sql_parse.cc:1459:18
    #22 0x6606923 in handle_connection(void*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:303:13
    #23 0x8f3b26d in pfs_spawn_thread(void*) /root/mysql-server/storage/perfschema/pfs.cc:3043:3
    #24 0x7ffff7fa3608 in start_thread /build/glibc-SzIz7B/glibc-2.31/nptl/pthread_create.c:477:8

Thread T42 (connection) created by T0 here:
    #0 0x567d3ec in pthread_create (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x567d3ec)
    #1 0x8f3afef in pfs_spawn_thread_vc(unsigned int, unsigned int, my_thread_handle*, pthread_attr_t const*, void* (*)(void*), void*) /root/mysql-server/storage/perfschema/pfs.cc:3089:22
    #2 0x6606482 in Per_thread_connection_handler::add_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:420:7
    #3 0x5a453b1 in Connection_handler_manager::process_new_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_manager.cc:260:29
    #4 0x56e93b9 in Connection_acceptor<Mysqld_socket_listener>::connection_event_loop() /root/mysql-server/sql/conn_handler/connection_acceptor.h:65:41
    #5 0x56dc63d in mysqld_main(int, char**) /root/mysql-server/sql/mysqld.cc:8355:27
    #6 0x7ffff757c082 in __libc_start_main /build/glibc-SzIz7B/glibc-2.31/csu/../csu/libc-start.c:308:16

SUMMARY: AddressSanitizer: heap-buffer-overflow /root/mysql-server/sql/table.cc:3395:61 in free_blob_buffers_and_reset(TABLE*, unsigned int)
Shadow bytes around the buggy address:
  0x0c0c801653a0: fa fa fa fa fd fd fd fd fd fd fd fa fa fa fa fa
  0x0c0c801653b0: fd fd fd fd fd fd fd fa fa fa fa fa 00 00 00 00
  0x0c0c801653c0: 00 00 00 fa fa fa fa fa 00 00 00 00 00 00 00 fa
  0x0c0c801653d0: fa fa fa fa 00 00 00 00 00 00 00 fa fa fa fa fa
  0x0c0c801653e0: 00 00 00 00 00 00 00 fa fa fa fa fa 00 00 00 00
=>0x0c0c801653f0: 00 00 00 fa fa fa fa fa 00 00 00 00 00 00 00[fa]
  0x0c0c80165400: fa fa fa fa 00 00 00 00 00 00 00 fa fa fa fa fa
  0x0c0c80165410: 00 00 00 00 00 00 00 00 fa fa fa fa 00 00 00 00
  0x0c0c80165420: 00 00 00 fa fa fa fa fa 00 00 00 00 00 00 00 fa
  0x0c0c80165430: fa fa fa fa fd fd fd fd fd fd fd fd fa fa fa fa
  0x0c0c80165440: fd fd fd fd fd fd fd fa fa fa fa fa fd fd fd fd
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
==2397004==ABORTING
*/