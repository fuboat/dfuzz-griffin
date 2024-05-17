CREATE TABLE v0 ( v1 TINYINT , b SMALLINT , v2 MEDIUMINT , d INT , v3 BIGINT PRIMARY KEY REFERENCES v0 ) ;
INSERT INTO v0 VALUES ( 87 , 59 , 11 , 2147483647 , 3 ) ;
INSERT INTO v0 VALUES ( -1 , 83 , 70 , -128 , 29 ) ;
SELECT ( AVG ( v2 ) OVER ( PARTITION BY v1 , v2 ORDER BY v2) , v2 ) IN ( SELECT v2 AS v4 , v2 AS v5 FROM v0 WHERE v3 > 69 GROUP BY v1 , v1 ) FROM v0 WINDOW x AS ( ORDER BY v1 RANGE BETWEEN 1 PRECEDING AND 1 PRECEDING ) ORDER BY v3 ;

/*
2023-08-15T08:32:31Z UTC - mysqld got signal 11 ;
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
/usr/sbin/mysqld() [0x213e2a0]
/usr/sbin/mysqld(Item_sum_avg::val_decimal(my_decimal*)+0x565) [0x122b1d5]
/usr/sbin/mysqld(Item_ref::val_decimal(my_decimal*)+0x23) [0x1131533]
/usr/sbin/mysqld(Item_cache_decimal::cache_value()+0x38) [0x1136018]
/usr/sbin/mysqld(Item_cache_row::cache_value()+0xbb) [0x1131c4b]
/usr/sbin/mysqld(Item_in_optimizer::val_int()+0x49) [0x1156919]
/usr/sbin/mysqld(Item::save_in_field_inner(Field*, bool)+0x13a) [0x113383a]
/usr/sbin/mysqld(copy_funcs(Temp_table_param*, THD const*, Copy_func_type)+0x65) [0xe3d615]
/usr/sbin/mysqld(BufferingWindowIterator::Read()+0x173) [0x13ed123]
/usr/sbin/mysqld(MaterializeIterator<DummyIteratorProfiler>::MaterializeQueryBlock(materialize_iterator::QueryBlock const&, unsigned long long*)+0x112) [0x13dfed2]
/usr/sbin/mysqld(MaterializeIterator<DummyIteratorProfiler>::Init()+0x343) [0x13e0ed3]
/usr/sbin/mysqld(filesort(THD*, Filesort*, RowIterator*, unsigned long, unsigned long long, Filesort_info*, Sort_result*, unsigned long long*)+0x220) [0x10f34a0]
/usr/sbin/mysqld(SortingIterator::DoSort()+0x70) [0x1257fa0]
/usr/sbin/mysqld(SortingIterator::Init()+0x34) [0x1258034]
/usr/sbin/mysqld(Query_expression::ExecuteIteratorQuery(THD*)+0x268) [0xf5cbd8]
/usr/sbin/mysqld(Query_expression::execute(THD*)+0x30) [0xf5cfd0]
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
Query (7fff7c2b5740): SELECT ( AVG ( v2 ) OVER ( PARTITION BY v1 , v2 ORDER BY v2) , v2 ) IN ( SELECT v2 AS v4 , v2 AS v5 FROM v0 WHERE v3 > 69 GROUP BY v1 , v1 ) FROM v0 WINDOW x AS ( ORDER BY v1 RANGE BETWEEN 1 PRECEDING AND 1 PRECEDING ) ORDER BY v3
Connection ID (thread ID): 8
Status: NOT_KILLED

The manual page at http://dev.mysql.com/doc/mysql/en/crashing.html contains
information that should help you find out what is causing the crash.
*/

/*
=================================================================
==2399292==ERROR: AddressSanitizer: stack-buffer-overflow on address 0x7fffc650d4dc at pc 0x000007f93a45 bp 0x7fffc650d1b0 sp 0x7fffc650d1a8
WRITE of size 4 at 0x7fffc650d4dc thread T42 (connection)
    #0 0x7f93a44 in do_sub(decimal_t const*, decimal_t const*, decimal_t*) /root/mysql-server/mysys/decimal.cc:1995:34
    #1 0x586134a in my_decimal_add(unsigned int, my_decimal*, my_decimal const*, my_decimal const*) /root/mysql-server/sql/my_decimal.h:375:42
    #2 0x5bb07e4 in Item_sum_avg::val_decimal(my_decimal*) /root/mysql-server/sql/item_sum.cc:2347:9
    #3 0x57f7415 in Item_ref::val_decimal(my_decimal*) /root/mysql-server/sql/item.cc:8579:33
    #4 0x5816e1a in Item_cache_decimal::cache_value() /root/mysql-server/sql/item.cc:10117:30
    #5 0x58188d7 in Item_cache_row::cache_value() /root/mysql-server/sql/item.cc:10292:18
    #6 0x5a63c2d in Item_in_optimizer::val_int() /root/mysql-server/sql/item_cmpfunc.cc:2338:10
    #7 0x5801ae4 in Item::save_in_field_inner(Field*, bool) /root/mysql-server/sql/item.cc:6890:23
    #8 0x60f626a in copy_funcs(Temp_table_param*, THD const*, Copy_func_type) /root/mysql-server/sql/sql_executor.cc:436:20
    #9 0x5c32ffa in BufferingWindowIterator::Read() /root/mysql-server/sql/iterators/window_iterators.cc:1657:13
    #10 0x5b9ab4c in MaterializeIterator<DummyIteratorProfiler>::MaterializeQueryBlock(materialize_iterator::QueryBlock const&, unsigned long long*) /root/mysql-server/sql/iterators/composite_iterators.cc:1189:48
    #11 0x5b990db in MaterializeIterator<DummyIteratorProfiler>::Init() /root/mysql-server/sql/iterators/composite_iterators.cc:930:11
    #12 0x5bfe6be in filesort(THD*, Filesort*, RowIterator*, unsigned long, unsigned long long, Filesort_info*, Sort_result*, unsigned long long*) /root/mysql-server/sql/filesort.cc:408:24
    #13 0x5c30446 in SortingIterator::DoSort() /root/mysql-server/sql/iterators/sorting_iterator.cc:531:16
    #14 0x5c2fc6a in SortingIterator::Init() /root/mysql-server/sql/iterators/sorting_iterator.cc:444:7
    #15 0x6486d51 in Query_expression::ExecuteIteratorQuery(THD*) /root/mysql-server/sql/sql_union.cc:1763:26
    #16 0x64875f1 in Query_expression::execute(THD*) /root/mysql-server/sql/sql_union.cc:1823:10
    #17 0x63634cf in Sql_cmd_dml::execute_inner(THD*) /root/mysql-server/sql/sql_select.cc:1022:15
    #18 0x6361eee in Sql_cmd_dml::execute(THD*) /root/mysql-server/sql/sql_select.cc:793:7
    #19 0x6284862 in mysql_execute_command(THD*, bool) /root/mysql-server/sql/sql_parse.cc:4797:29
    #20 0x6280c81 in dispatch_sql_command(THD*, Parser_state*) /root/mysql-server/sql/sql_parse.cc:5447:19
    #21 0x627c2cf in dispatch_command(THD*, COM_DATA const*, enum_server_command) /root/mysql-server/sql/sql_parse.cc:2112:7
    #22 0x627ef2d in do_command(THD*) /root/mysql-server/sql/sql_parse.cc:1459:18
    #23 0x6606923 in handle_connection(void*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:303:13
    #24 0x8f3b26d in pfs_spawn_thread(void*) /root/mysql-server/storage/perfschema/pfs.cc:3043:3
    #25 0x7ffff7fa3608 in start_thread /build/glibc-SzIz7B/glibc-2.31/nptl/pthread_create.c:477:8
    #26 0x7ffff7677132 in clone /build/glibc-SzIz7B/glibc-2.31/misc/../sysdeps/unix/sysv/linux/x86_64/clone.S:95

Address 0x7fffc650d4dc is located in stack of thread T42 (connection) at offset 124 in frame
    #0 0x5bb032f in Item_sum_avg::val_decimal(my_decimal*) /root/mysql-server/sql/item_sum.cc:2317

  This frame has 3 object(s):
    [32, 96) 'cnt' (line 2319)
    [128, 192) 'tmp' (line 2340) <== Memory access at offset 124 underflows this variable
    [224, 288) 'tmp65' (line 2374)
HINT: this may be a false positive if your program uses some custom stack unwind mechanism, swapcontext or vfork
      (longjmp and C++ exceptions *are* supported)
Thread T42 (connection) created by T0 here:
    #0 0x567d3ec in pthread_create (/root/bin_original_asan/usr/local/mysql/bin/mysqld+0x567d3ec)
    #1 0x8f3afef in pfs_spawn_thread_vc(unsigned int, unsigned int, my_thread_handle*, pthread_attr_t const*, void* (*)(void*), void*) /root/mysql-server/storage/perfschema/pfs.cc:3089:22
    #2 0x6606482 in Per_thread_connection_handler::add_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_per_thread.cc:420:7
    #3 0x5a453b1 in Connection_handler_manager::process_new_connection(Channel_info*) /root/mysql-server/sql/conn_handler/connection_handler_manager.cc:260:29
    #4 0x56e93b9 in Connection_acceptor<Mysqld_socket_listener>::connection_event_loop() /root/mysql-server/sql/conn_handler/connection_acceptor.h:65:41
    #5 0x56dc63d in mysqld_main(int, char**) /root/mysql-server/sql/mysqld.cc:8355:27
    #6 0x7ffff757c082 in __libc_start_main /build/glibc-SzIz7B/glibc-2.31/csu/../csu/libc-start.c:308:16

SUMMARY: AddressSanitizer: stack-buffer-overflow /root/mysql-server/mysys/decimal.cc:1995:34 in do_sub(decimal_t const*, decimal_t const*, decimal_t*)
Shadow bytes around the buggy address:
  0x100078c99a40: 00 f2 f2 f2 04 f2 04 f2 04 f2 04 f2 04 f2 04 f2
  0x100078c99a50: 00 f2 f2 f2 00 f2 f2 f2 f8 f3 f3 f3 00 00 00 00
  0x100078c99a60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0x100078c99a70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0x100078c99a80: 00 00 00 00 00 00 00 00 00 00 00 00 f1 f1 f1 f1
=>0x100078c99a90: 00 00 00 00 00 00 00 00 f2 f2 f2[f2]00 00 00 00
  0x100078c99aa0: 00 00 00 00 f2 f2 f2 f2 f8 f8 f8 f8 f8 f8 f8 f8
  0x100078c99ab0: f3 f3 f3 f3 00 00 00 00 00 00 00 00 00 00 00 00
  0x100078c99ac0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0x100078c99ad0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0x100078c99ae0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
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
==2399292==ABORTING
*/