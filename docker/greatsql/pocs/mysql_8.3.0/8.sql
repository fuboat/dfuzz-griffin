SELECT MASTER_POS_WAIT('{"c":4}', '$.a', 1, JSON_ARRAY());

/*
==468==ERROR: AddressSanitizer: heap-buffer-overflow on address 0x6040000791b8 at pc 0x000002e54c96 bp 0x7f7a9091c5a0 sp 0x7f7a9091bd60
READ of size 9 at 0x6040000791b8 thread T42 (connection)
    #0 0x2e54c95 in strlen (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x2e54c95)
    #1 0x2ef5e52 in std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) /usr/bin/../lib/gcc/x86_64-linux-gnu/10/../../../../include/c++/10/bits/basic_string.h:536:36
    #2 0x511c3ee in Multisource_info::get_mi(char const*) /root/mysql-server/sql/rpl_msr.cc:97:30
    #3 0x39445ec in Item_source_pos_wait::val_int() /root/mysql-server/sql/item_func.cc:5134:22
    #4 0x385fb9c in Item::send(Protocol*, String*) /root/mysql-server/sql/item.cc:7565:27
    #5 0x3074290 in THD::send_result_set_row(mem_root_deque<Item*> const&) /root/mysql-server/sql/sql_class.cc:2888:15
    #6 0x3c2a59c in Query_result_send::send_data(THD*, mem_root_deque<Item*> const&) /root/mysql-server/sql/query_result.cc:102:12
    #7 0x33da00d in Query_expression::ExecuteIteratorQuery(THD*) /root/mysql-server/sql/sql_union.cc:1792:25
    #8 0x33da8f1 in Query_expression::execute(THD*) /root/mysql-server/sql/sql_union.cc:1830:10
    #9 0x32b3d83 in Sql_cmd_dml::execute_inner(THD*) /root/mysql-server/sql/sql_select.cc:1027:15
    #10 0x32b280f in Sql_cmd_dml::execute(THD*) /root/mysql-server/sql/sql_select.cc:781:7
    #11 0x31d810a in mysql_execute_command(THD*, bool) /root/mysql-server/sql/sql_parse.cc:4646:29
    #12 0x3247095 in Prepared_statement::execute(THD*, String*, bool) /root/mysql-server/sql/sql_prepare.cc:3664:12
    #13 0x3242d23 in Prepared_statement::execute_loop(THD*, String*, bool) /root/mysql-server/sql/sql_prepare.cc:3072:11
    #14 0x3242749 in mysqld_stmt_execute(THD*, Prepared_statement*, bool, unsigned long, PS_PARAM*) /root/mysql-server/sql/sql_prepare.cc:1923:11
    #15 0x31cff19 in dispatch_command(THD*, COM_DATA const*, enum_server_command) /root/mysql-server/sql/sql_parse.cc:2013:9
    #16 0x31d247d in do_command(THD*) /root/mysql-server/sql/sql_parse.cc:1462:18
    #17 0x352b813 in handle_connection(void*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:303:13
    #18 0x6774fdd in pfs_spawn_thread(void*) /root/mysql-server/storage/perfschema/pfs.cc:3050:3
    #19 0x7f7ac26e4608 in start_thread /build/glibc-wuryBv/glibc-2.31/nptl/pthread_create.c:477:8
    #20 0x7f7ac1da6352 in clone /build/glibc-wuryBv/glibc-2.31/misc/../sysdeps/unix/sysv/linux/x86_64/clone.S:95

0x6040000791b8 is located 0 bytes to the right of 40-byte region [0x604000079190,0x6040000791b8)
allocated by thread T42 (connection) here:
    #0 0x2ebd9ed in malloc (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x2ebd9ed)
    #1 0x56c1440 in void* my_raw_malloc<&(redirecting_allocator(unsigned long, int))>(unsigned long, int) /root/mysql-server/mysys/my_malloc.cc:322:11
    #2 0x56c0bfe in void* my_internal_malloc<&(redirecting_allocator(unsigned long, int))>(unsigned int, unsigned long, int) /root/mysql-server/mysys/my_malloc.cc:372:28
    #3 0x34e4503 in String::mem_realloc(unsigned long, bool) /root/mysql-server/sql-common/sql_string.cc:127:21
    #4 0x34e471e in String::mem_realloc_exp(unsigned long) /root/mysql-server/sql-common/sql_string.cc:169:7
    #5 0x2f9014c in String::append(char) /root/mysql-server/include/sql_string.h:542:11
    #6 0x34fd2f9 in wrapper_to_string(Json_wrapper const&, String*, bool, bool, char const*, unsigned long, std::function<void ()> const&) /root/mysql-server/sql-common/json_dom.cc:1535:19
    #7 0x34fcfb5 in Json_wrapper::to_string(String*, bool, char const*, std::function<void ()> const&) const /root/mysql-server/sql-common/json_dom.cc:1707:10
    #8 0x397ef5e in val_string_from_json(Item_func*, String*) /root/mysql-server/sql/item_json_func.cc:1364:10
    #9 0x39445cc in Item_source_pos_wait::val_int() /root/mysql-server/sql/item_func.cc:5129:34
    #10 0x385fb9c in Item::send(Protocol*, String*) /root/mysql-server/sql/item.cc:7565:27
    #11 0x3074290 in THD::send_result_set_row(mem_root_deque<Item*> const&) /root/mysql-server/sql/sql_class.cc:2888:15
    #12 0x3c2a59c in Query_result_send::send_data(THD*, mem_root_deque<Item*> const&) /root/mysql-server/sql/query_result.cc:102:12
    #13 0x33da00d in Query_expression::ExecuteIteratorQuery(THD*) /root/mysql-server/sql/sql_union.cc:1792:25
    #14 0x33da8f1 in Query_expression::execute(THD*) /root/mysql-server/sql/sql_union.cc:1830:10
    #15 0x32b3d83 in Sql_cmd_dml::execute_inner(THD*) /root/mysql-server/sql/sql_select.cc:1027:15
    #16 0x32b280f in Sql_cmd_dml::execute(THD*) /root/mysql-server/sql/sql_select.cc:781:7
    #17 0x31d810a in mysql_execute_command(THD*, bool) /root/mysql-server/sql/sql_parse.cc:4646:29
    #18 0x3247095 in Prepared_statement::execute(THD*, String*, bool) /root/mysql-server/sql/sql_prepare.cc:3664:12
    #19 0x3242d23 in Prepared_statement::execute_loop(THD*, String*, bool) /root/mysql-server/sql/sql_prepare.cc:3072:11
    #20 0x3242749 in mysqld_stmt_execute(THD*, Prepared_statement*, bool, unsigned long, PS_PARAM*) /root/mysql-server/sql/sql_prepare.cc:1923:11
    #21 0x31cff19 in dispatch_command(THD*, COM_DATA const*, enum_server_command) /root/mysql-server/sql/sql_parse.cc:2013:9
    #22 0x31d247d in do_command(THD*) /root/mysql-server/sql/sql_parse.cc:1462:18
    #23 0x352b813 in handle_connection(void*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:303:13
    #24 0x6774fdd in pfs_spawn_thread(void*) /root/mysql-server/storage/perfschema/pfs.cc:3050:3
    #25 0x7f7ac26e4608 in start_thread /build/glibc-wuryBv/glibc-2.31/nptl/pthread_create.c:477:8

Thread T42 (connection) created by T0 here:
    #0 0x2ea80ec in pthread_create (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x2ea80ec)
    #1 0x6774d5f in pfs_spawn_thread_vc(unsigned int, unsigned int, my_thread_handle*, pthread_attr_t const*, void* (*)(void*), void*) /root/mysql-server/storage/perfschema/pfs.cc:3096:22
    #2 0x352b372 in Per_thread_connection_handler::add_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:420:7
    #3 0x37100e1 in Connection_handler_manager::process_new_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_manager.cc:260:29
    #4 0x2f0d3b9 in Connection_acceptor<Mysqld_socket_listener>::connection_event_loop() /root/mysql-server/sql/conn_handler/connection_acceptor.h:65:41
    #5 0x2f00952 in mysqld_main(int, char**) /root/mysql-server/sql/mysqld.cc:10097:27
    #6 0x7f7ac1cab082 in __libc_start_main /build/glibc-wuryBv/glibc-2.31/csu/../csu/libc-start.c:308:16

SUMMARY: AddressSanitizer: heap-buffer-overflow (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x2e54c95) in strlen
Shadow bytes around the buggy address:
  0x0c08800071e0: fa fa fd fd fd fd fd fa fa fa fd fd fd fd fd fa
  0x0c08800071f0: fa fa fd fd fd fd fd fa fa fa fd fd fd fd fd fa
  0x0c0880007200: fa fa fd fd fd fd fd fa fa fa fd fd fd fd fd fa
  0x0c0880007210: fa fa fd fd fd fd fd fa fa fa fd fd fd fd fd fa
  0x0c0880007220: fa fa fd fd fd fd fd fa fa fa fd fd fd fd fd fa
=>0x0c0880007230: fa fa 00 00 00 00 00[fa]fa fa fa fa fa fa fa fa
  0x0c0880007240: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c0880007250: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c0880007260: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c0880007270: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c0880007280: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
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
==468==ABORTING
*/