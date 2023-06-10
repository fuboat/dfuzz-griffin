CREATE TABLE t1 (c1 CHAR(5));
BEGIN TRANSACTION;
DROP TABLE IF EXISTS t1;
CREATE TABLE T1 (C1 CHAR(5));
ROLLBACK;
/*
=================================================================
==1091==ERROR: AddressSanitizer: heap-use-after-free on address 0x60b0000239e0 at pc 0x000002663b1b bp 0x7ffd34ec25b0 sp 0x7ffd34ec25a8
READ of size 8 at 0x60b0000239e0 thread T0
    #0 0x2663b1a in duckdb::CatalogSet::Undo(duckdb::CatalogEntry*) /root/duckdb/src/catalog/catalog_set.cpp:634:6
    #1 0x4a4f206 in duckdb::RollbackState::RollbackEntry(duckdb::UndoFlags, unsigned char*) /root/duckdb/src/transaction/rollback_state.cpp:21:23
    #2 0x4a51747 in duckdb::UndoBuffer::Rollback()::$_4::operator()(duckdb::UndoFlags, unsigned char*) const /root/duckdb/src/transaction/undo_buffer.cpp:151:69
    #3 0x4a42d7c in void duckdb::UndoBuffer::ReverseIterateEntries<duckdb::UndoBuffer::Rollback()::$_4>(duckdb::UndoBuffer::Rollback()::$_4&&) /root/duckdb/src/transaction/undo_buffer.cpp:97:4
    #4 0x4a3b728 in duckdb::UndoBuffer::Rollback() /root/duckdb/src/transaction/undo_buffer.cpp:151:2
    #5 0x4a308e8 in duckdb::DuckTransaction::Rollback() /root/duckdb/src/transaction/duck_transaction.cpp:148:14
    #6 0x4a382fe in duckdb::DuckTransactionManager::RollbackTransaction(duckdb::Transaction*) /root/duckdb/src/transaction/duck_transaction_manager.cpp:247:15
    #7 0x4a3e428 in duckdb::MetaTransaction::Rollback() /root/duckdb/src/transaction/meta_transaction.cpp:77:23
    #8 0x4a43552 in duckdb::TransactionContext::Rollback() /root/duckdb/src/transaction/transaction_context.cpp:67:15
    #9 0x3e646a4 in duckdb::ClientContext::Destroy() /root/duckdb/src/main/client_context.cpp:88:16
    #10 0x3e643b4 in duckdb::ClientContext::~ClientContext() /root/duckdb/src/main/client_context.cpp:76:2
    #11 0x41040ae in void __gnu_cxx::new_allocator<duckdb::ClientContext>::destroy<duckdb::ClientContext>(duckdb::ClientContext*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/ext/new_allocator.h:152:10
    #12 0x4103f56 in void std::allocator_traits<std::allocator<duckdb::ClientContext> >::destroy<duckdb::ClientContext>(std::allocator<duckdb::ClientContext>&, duckdb::ClientContext*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/alloc_traits.h:496:8
    #13 0x4103603 in std::_Sp_counted_ptr_inplace<duckdb::ClientContext, std::allocator<duckdb::ClientContext>, (__gnu_cxx::_Lock_policy)2>::_M_dispose() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/shared_ptr_base.h:557:2
    #14 0x219d55c in std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/shared_ptr_base.h:155:6
    #15 0x219d389 in std::__shared_count<(__gnu_cxx::_Lock_policy)2>::~__shared_count() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/shared_ptr_base.h:730:11
    #16 0x415ba4c in std::__shared_ptr<duckdb::ClientContext, (__gnu_cxx::_Lock_policy)2>::~__shared_ptr() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/shared_ptr_base.h:1169:31
    #17 0x3fa9f18 in std::shared_ptr<duckdb::ClientContext>::~shared_ptr() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/shared_ptr.h:103:11
    #18 0x3ea01d7 in duckdb::Connection::~Connection() /root/duckdb/src/main/connection.cpp:35:1
    #19 0x21a19ac in std::default_delete<duckdb::Connection>::operator()(duckdb::Connection*) const /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/unique_ptr.h:81:2
    #20 0x218e0a1 in std::unique_ptr<duckdb::Connection, std::default_delete<duckdb::Connection> >::~unique_ptr() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/unique_ptr.h:292:4
    #21 0x218e829 in sqlite3::~sqlite3() /root/duckdb/tools/sqlite3_api_wrapper/sqlite3_udf_api/include/udf_struct_sqlite3.h:16:8
    #22 0x2173429 in duckdb_shell_sqlite3_close /root/duckdb/tools/sqlite3_api_wrapper/sqlite3_api_wrapper.cpp:138:3
    #23 0x2058ec4 in close_db /root/duckdb/tools/shell/shell.c:14382:12
    #24 0x205f13a in main /root/duckdb/tools/shell/shell.c:21021:5
    #25 0x7faf9ffac082 in __libc_start_main /build/glibc-SzIz7B/glibc-2.31/csu/../csu/libc-start.c:308:16
    #26 0x1f913fd in _start (/root/bin_original_asan/usr/local/bin/duckdb+0x1f913fd)

0x60b0000239e0 is located 96 bytes inside of 104-byte region [0x60b000023980,0x60b0000239e8)
freed by thread T0 here:
    #0 0x203dbdd in operator delete(void*) (/root/bin_original_asan/usr/local/bin/duckdb+0x203dbdd)
    #1 0x2618221 in duckdb::CatalogEntry::~CatalogEntry() /root/duckdb/src/catalog/catalog_entry.cpp:12:31
    #2 0x25972d8 in std::default_delete<duckdb::CatalogEntry>::operator()(duckdb::CatalogEntry*) const /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/unique_ptr.h:81:2
    #3 0x255dac1 in std::unique_ptr<duckdb::CatalogEntry, std::default_delete<duckdb::CatalogEntry> >::~unique_ptr() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/unique_ptr.h:292:4
    #4 0x26181b0 in duckdb::CatalogEntry::~CatalogEntry() /root/duckdb/src/catalog/catalog_entry.cpp:13:1
    #5 0x2579728 in duckdb::StandardEntry::~StandardEntry() /root/duckdb/src/include/duckdb/catalog/standard_entry.hpp:23:2
    #6 0x2578679 in duckdb::TableCatalogEntry::~TableCatalogEntry() /root/duckdb/src/include/duckdb/catalog/catalog_entry/table_catalog_entry.hpp:44:7
    #7 0x25787cc in duckdb::DuckTableEntry::~DuckTableEntry() /root/duckdb/src/include/duckdb/catalog/catalog_entry/duck_table_entry.hpp:16:7
    #8 0x2578828 in duckdb::DuckTableEntry::~DuckTableEntry() /root/duckdb/src/include/duckdb/catalog/catalog_entry/duck_table_entry.hpp:16:7
    #9 0x25972d8 in std::default_delete<duckdb::CatalogEntry>::operator()(duckdb::CatalogEntry*) const /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/unique_ptr.h:81:2
    #10 0x255dac1 in std::unique_ptr<duckdb::CatalogEntry, std::default_delete<duckdb::CatalogEntry> >::~unique_ptr() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/unique_ptr.h:292:4
    #11 0x268e5d8 in duckdb::EntryValue::~EntryValue() /root/duckdb/src/include/duckdb/catalog/catalog_set.hpp:39:8
    #12 0x269e04c in std::pair<unsigned long const, duckdb::EntryValue>::~pair() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/stl_pair.h:208:12
    #13 0x269dfee in void __gnu_cxx::new_allocator<std::__detail::_Hash_node<std::pair<unsigned long const, duckdb::EntryValue>, false> >::destroy<std::pair<unsigned long const, duckdb::EntryValue> >(std::pair<unsigned long const, duckdb::EntryValue>*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/ext/new_allocator.h:152:10
    #14 0x269dd96 in void std::allocator_traits<std::allocator<std::__detail::_Hash_node<std::pair<unsigned long const, duckdb::EntryValue>, false> > >::destroy<std::pair<unsigned long const, duckdb::EntryValue> >(std::allocator<std::__detail::_Hash_node<std::pair<unsigned long const, duckdb::EntryValue>, false> >&, std::pair<unsigned long const, duckdb::EntryValue>*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/alloc_traits.h:496:8
    #15 0x269dd37 in std::__detail::_Hashtable_alloc<std::allocator<std::__detail::_Hash_node<std::pair<unsigned long const, duckdb::EntryValue>, false> > >::_M_deallocate_node(std::__detail::_Hash_node<std::pair<unsigned long const, duckdb::EntryValue>, false>*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/hashtable_policy.h:2102:7
    #16 0x26a6838 in std::_Hashtable<unsigned long, std::pair<unsigned long const, duckdb::EntryValue>, std::allocator<std::pair<unsigned long const, duckdb::EntryValue> >, std::__detail::_Select1st, std::equal_to<unsigned long>, std::hash<unsigned long>, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<false, false, true> >::_M_erase(unsigned long, std::__detail::_Hash_node_base*, std::__detail::_Hash_node<std::pair<unsigned long const, duckdb::EntryValue>, false>*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/hashtable.h:1921:13
    #17 0x26a5fa7 in std::_Hashtable<unsigned long, std::pair<unsigned long const, duckdb::EntryValue>, std::allocator<std::pair<unsigned long const, duckdb::EntryValue> >, std::__detail::_Select1st, std::equal_to<unsigned long>, std::hash<unsigned long>, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<false, false, true> >::_M_erase(std::integral_constant<bool, true>, unsigned long const&) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/hashtable.h:1947:7
    #18 0x26a5c64 in std::_Hashtable<unsigned long, std::pair<unsigned long const, duckdb::EntryValue>, std::allocator<std::pair<unsigned long const, duckdb::EntryValue> >, std::__detail::_Select1st, std::equal_to<unsigned long>, std::hash<unsigned long>, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<false, false, true> >::erase(unsigned long const&) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/hashtable.h:804:16
    #19 0x26a5bd4 in std::unordered_map<unsigned long, duckdb::EntryValue, std::hash<unsigned long>, std::equal_to<unsigned long>, std::allocator<std::pair<unsigned long const, duckdb::EntryValue> > >::erase(unsigned long const&) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/unordered_map.h:816:21
    #20 0x268fed1 in duckdb::EntryIndex::~EntryIndex() /root/duckdb/src/include/duckdb/catalog/mapping_value.hpp:37:21
    #21 0x26e0c25 in duckdb::MappingValue::~MappingValue() /root/duckdb/src/include/duckdb/catalog/mapping_value.hpp:80:8
    #22 0x26e068c in std::default_delete<duckdb::MappingValue>::operator()(duckdb::MappingValue*) const /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/unique_ptr.h:81:2
    #23 0x2692f11 in std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> >::~unique_ptr() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/unique_ptr.h:292:4
    #24 0x269cfac in std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > >::~pair() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/stl_pair.h:208:12
    #25 0x269cf4e in void __gnu_cxx::new_allocator<std::__detail::_Hash_node<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > >, true> >::destroy<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > > >(std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > >*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/ext/new_allocator.h:152:10
    #26 0x269ccf6 in void std::allocator_traits<std::allocator<std::__detail::_Hash_node<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > >, true> > >::destroy<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > > >(std::allocator<std::__detail::_Hash_node<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > >, true> >&, std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > >*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/alloc_traits.h:496:8
    #27 0x269cc97 in std::__detail::_Hashtable_alloc<std::allocator<std::__detail::_Hash_node<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > >, true> > >::_M_deallocate_node(std::__detail::_Hash_node<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > >, true>*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/hashtable_policy.h:2102:7
    #28 0x26e5a48 in std::_Hashtable<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > >, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > > >, std::__detail::_Select1st, duckdb::CaseInsensitiveStringEquality, duckdb::CaseInsensitiveStringHashFunction, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<true, false, true> >::_M_erase(unsigned long, std::__detail::_Hash_node_base*, std::__detail::_Hash_node<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > >, true>*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/hashtable.h:1921:13
    #29 0x26e4df6 in std::_Hashtable<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > >, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > > >, std::__detail::_Select1st, duckdb::CaseInsensitiveStringEquality, duckdb::CaseInsensitiveStringHashFunction, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<true, false, true> >::erase(std::__detail::_Node_const_iterator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, std::unique_ptr<duckdb::MappingValue, std::default_delete<duckdb::MappingValue> > >, false, true>) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/hashtable.h:1896:14

previously allocated by thread T0 here:
    #0 0x203d37d in operator new(unsigned long) (/root/bin_original_asan/usr/local/bin/duckdb+0x203d37d)
    #1 0x2691abc in std::unique_ptr<duckdb::CatalogEntry, std::default_delete<duckdb::CatalogEntry> > duckdb::make_unique<duckdb::CatalogEntry, duckdb::CatalogType, duckdb::Catalog*&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&>(duckdb::CatalogType&&, duckdb::Catalog*&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&) /root/duckdb/src/include/duckdb/common/helper.hpp:41:23
    #2 0x2656eda in duckdb::CatalogSet::DropEntryInternal(duckdb::CatalogTransaction, duckdb::EntryIndex, duckdb::CatalogEntry&, bool) /root/duckdb/src/catalog/catalog_set.cpp:303:15
    #3 0x265858a in duckdb::CatalogSet::DropEntry(duckdb::CatalogTransaction, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool, bool) /root/duckdb/src/catalog/catalog_set.cpp:331:2
    #4 0x2502359 in duckdb::DuckSchemaEntry::DropEntry(duckdb::ClientContext&, duckdb::DropInfo*) /root/duckdb/src/catalog/catalog_entry/duck_schema_entry.cpp:267:11
    #5 0x26260d2 in duckdb::Catalog::DropEntry(duckdb::ClientContext&, duckdb::DropInfo*) /root/duckdb/src/catalog/catalog.cpp:306:17
    #6 0x7528e7d in duckdb::PhysicalDrop::GetData(duckdb::ExecutionContext&, duckdb::DataChunk&, duckdb::GlobalSourceState&, duckdb::LocalSourceState&) const /root/duckdb/src/execution/operator/schema/physical_drop.cpp:61:11
    #7 0x41fb683 in duckdb::PipelineExecutor::FetchFromSource(duckdb::DataChunk&) /root/duckdb/src/parallel/pipeline_executor.cpp:312:19
    #8 0x41ee722 in duckdb::PipelineExecutor::ExecutePull(duckdb::DataChunk&) /root/duckdb/src/parallel/pipeline_executor.cpp:182:5
    #9 0x41edd8e in duckdb::Executor::FetchChunk() /root/duckdb/src/parallel/executor.cpp:534:18
    #10 0x3e65b11 in duckdb::ClientContext::FetchInternal(duckdb::ClientContextLock&, duckdb::Executor&, duckdb::BaseQueryResult&) /root/duckdb/src/main/client_context.cpp:105:25
    #11 0x3e6dde0 in duckdb::ClientContext::FetchResultInternal(duckdb::ClientContextLock&, duckdb::PendingQueryResult&) /root/duckdb/src/main/client_context.cpp:281:17
    #12 0x3e81dfa in duckdb::PendingQueryResult::ExecuteInternal(duckdb::ClientContextLock&) /root/duckdb/src/main/pending_query_result.cpp:63:25
    #13 0x3e8d1d3 in duckdb::PendingQueryResult::Execute() /root/duckdb/src/main/pending_query_result.cpp:70:9
    #14 0x3ea7187 in duckdb::PreparedStatement::Execute(std::vector<duckdb::Value, std::allocator<duckdb::Value> >&, bool) /root/duckdb/src/main/prepared_statement.cpp:73:18
    #15 0x2176817 in duckdb_shell_sqlite3_print_duckbox /root/duckdb/tools/sqlite3_api_wrapper/sqlite3_api_wrapper.cpp:237:35
    #16 0x212d962 in exec_prepared_stmt /root/duckdb/tools/shell/shell.c:12897:16
    #17 0x2095cab in shell_exec /root/duckdb/tools/shell/shell.c:13232:7
    #18 0x213958f in runOneSqlLine /root/duckdb/tools/shell/shell.c:20068:8
    #19 0x2098a3f in process_input /root/duckdb/tools/shell/shell.c:20186:17
    #20 0x205efe8 in main /root/duckdb/tools/shell/shell.c:21007:12
    #21 0x7faf9ffac082 in __libc_start_main /build/glibc-SzIz7B/glibc-2.31/csu/../csu/libc-start.c:308:16

SUMMARY: AddressSanitizer: heap-use-after-free /root/duckdb/src/catalog/catalog_set.cpp:634:6 in duckdb::CatalogSet::Undo(duckdb::CatalogEntry*)
Shadow bytes around the buggy address:
  0x0c167fffc6e0: 00 00 00 00 00 fa fa fa fa fa fa fa fa fa fd fd
  0x0c167fffc6f0: fd fd fd fd fd fd fd fd fd fd fd fa fa fa fa fa
  0x0c167fffc700: fa fa fa fa fd fd fd fd fd fd fd fd fd fd fd fd
  0x0c167fffc710: fd fa fa fa fa fa fa fa fa fa fd fd fd fd fd fd
  0x0c167fffc720: fd fd fd fd fd fd fd fa fa fa fa fa fa fa fa fa
=>0x0c167fffc730: fd fd fd fd fd fd fd fd fd fd fd fd[fd]fa fa fa
  0x0c167fffc740: fa fa fa fa fa fa fd fd fd fd fd fd fd fd fd fd
  0x0c167fffc750: fd fd fd fa fa fa fa fa fa fa fa fa fd fd fd fd
  0x0c167fffc760: fd fd fd fd fd fd fd fd fd fa fa fa fa fa fa fa
  0x0c167fffc770: fa fa fd fd fd fd fd fd fd fd fd fd fd fd fd fd
  0x0c167fffc780: fa fa fa fa fa fa fa fa fd fd fd fd fd fd fd fd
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
==1091==ABORTING
*/