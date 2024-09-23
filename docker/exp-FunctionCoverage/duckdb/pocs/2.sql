BEGIN TRANSACTION;
CREATE TABLE t3(x INTEGER, temp_var VARCHAR NOT NULL) WITH (block_size='2');
INSERT INTO t3 VALUES (9, REPEAT('a', 10000));
UPDATE t3 SET x = 1000;
COMMIT;
UPDATE t3 SET x = 4444;

/*
=================================================================
==1308==ERROR: AddressSanitizer: heap-use-after-free on address 0x61100006a080 at pc 0x0000046fc738 bp 0x7fff23476e10 sp 0x7fff23476e08
READ of size 8 at 0x61100006a080 thread T0
    #0 0x46fc737 in void duckdb::MergeUpdateLoopInternal<int, int, duckdb::ExtractStandardEntry>(duckdb::UpdateInfo*, int*, duckdb::UpdateInfo*, int*, long*, unsigned long, duckdb::SelectionVector const&) /root/duckdb/src/storage/table/update_segment.cpp:752:37
    #1 0x46ec09f in void duckdb::MergeUpdateLoop<int>(duckdb::UpdateInfo*, duckdb::Vector&, duckdb::UpdateInfo*, duckdb::Vector&, long*, unsigned long, duckdb::SelectionVector const&) /root/duckdb/src/storage/table/update_segment.cpp:864:2
    #2 0x461ee45 in duckdb::UpdateSegment::Update(duckdb::TransactionData, unsigned long, duckdb::Vector&, long*, unsigned long, duckdb::Vector&) /root/duckdb/src/storage/table/update_segment.cpp:1158:3
    #3 0x461c8e2 in duckdb::ColumnData::Update(duckdb::TransactionData, unsigned long, duckdb::Vector&, long*, unsigned long) /root/duckdb/src/storage/table/column_data.cpp:331:11
    #4 0x46a9bd9 in duckdb::StandardColumnData::Update(duckdb::TransactionData, unsigned long, duckdb::Vector&, long*, unsigned long) /root/duckdb/src/storage/table/standard_column_data.cpp:117:14
    #5 0x46789a3 in duckdb::RowGroup::Update(duckdb::TransactionData, duckdb::DataChunk&, long*, unsigned long, unsigned long, std::vector<duckdb::PhysicalIndex, std::allocator<duckdb::PhysicalIndex> > const&) /root/duckdb/src/storage/table/row_group.cpp:652:27
    #6 0x4697ad1 in duckdb::RowGroupCollection::Update(duckdb::TransactionData, long*, std::vector<duckdb::PhysicalIndex, std::allocator<duckdb::PhysicalIndex> > const&, duckdb::DataChunk&) /root/duckdb/src/storage/table/row_group_collection.cpp:454:14
    #7 0x48b3db1 in duckdb::DataTable::Update(duckdb::TableCatalogEntry&, duckdb::ClientContext&, duckdb::Vector&, std::vector<duckdb::PhysicalIndex, std::allocator<duckdb::PhysicalIndex> > const&, duckdb::DataChunk&) /root/duckdb/src/storage/data_table.cpp:1122:14
    #8 0x7429764 in duckdb::PhysicalUpdate::Sink(duckdb::ExecutionContext&, duckdb::GlobalSinkState&, duckdb::LocalSinkState&, duckdb::DataChunk&) const /root/duckdb/src/execution/operator/persistent/physical_update.cpp:123:9
    #9 0x41fcc6e in duckdb::PipelineExecutor::ExecutePushInternal(duckdb::DataChunk&, unsigned long) /root/duckdb/src/parallel/pipeline_executor.cpp:104:38
    #10 0x41fb0e2 in duckdb::PipelineExecutor::Execute(unsigned long) /root/duckdb/src/parallel/pipeline_executor.cpp:52:17
    #11 0x4294a9a in duckdb::PipelineTask::ExecuteTask(duckdb::TaskExecutionMode) /root/duckdb/src/parallel/pipeline.cpp:37:39
    #12 0x41db2b6 in duckdb::ExecutorTask::Execute(duckdb::TaskExecutionMode) /root/duckdb/src/parallel/executor_task.cpp:17:10
    #13 0x41eac06 in duckdb::Executor::ExecuteTask() /root/duckdb/src/parallel/executor.cpp:396:24
    #14 0x3e78281 in duckdb::ClientContext::ExecuteTaskInternal(duckdb::ClientContextLock&, duckdb::PendingQueryResult&) /root/duckdb/src/main/client_context.cpp:438:41
    #15 0x3ec6923 in duckdb::PendingQueryResult::ExecuteTaskInternal(duckdb::ClientContextLock&) /root/duckdb/src/main/pending_query_result.cpp:53:18
    #16 0x3e819fa in duckdb::PendingQueryResult::ExecuteInternal(duckdb::ClientContextLock&) /root/duckdb/src/main/pending_query_result.cpp:58:9
    #17 0x3e8d1d3 in duckdb::PendingQueryResult::Execute() /root/duckdb/src/main/pending_query_result.cpp:70:9
    #18 0x3ea7187 in duckdb::PreparedStatement::Execute(std::vector<duckdb::Value, std::allocator<duckdb::Value> >&, bool) /root/duckdb/src/main/prepared_statement.cpp:73:18
    #19 0x2176817 in duckdb_shell_sqlite3_print_duckbox /root/duckdb/tools/sqlite3_api_wrapper/sqlite3_api_wrapper.cpp:237:35
    #20 0x212d962 in exec_prepared_stmt /root/duckdb/tools/shell/shell.c:12897:16
    #21 0x2095cab in shell_exec /root/duckdb/tools/shell/shell.c:13232:7
    #22 0x213958f in runOneSqlLine /root/duckdb/tools/shell/shell.c:20068:8
    #23 0x2098a3f in process_input /root/duckdb/tools/shell/shell.c:20186:17
    #24 0x205efe8 in main /root/duckdb/tools/shell/shell.c:21007:12
    #25 0x7f371ca23082 in __libc_start_main /build/glibc-SzIz7B/glibc-2.31/csu/../csu/libc-start.c:308:16
    #26 0x1f913fd in _start (/root/bin_original_asan/usr/local/bin/duckdb+0x1f913fd)

0x61100006a080 is located 0 bytes inside of 240-byte region [0x61100006a080,0x61100006a170)
freed by thread T0 here:
    #0 0x203dbdd in operator delete(void*) (/root/bin_original_asan/usr/local/bin/duckdb+0x203dbdd)
    #1 0x47c3ed5 in std::default_delete<duckdb::UpdateSegment>::operator()(duckdb::UpdateSegment*) const /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/unique_ptr.h:81:2
    #2 0x4763711 in std::unique_ptr<duckdb::UpdateSegment, std::default_delete<duckdb::UpdateSegment> >::~unique_ptr() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/unique_ptr.h:292:4
    #3 0x4608be3 in duckdb::ColumnData::~ColumnData() /root/duckdb/src/storage/table/column_data.cpp:43:1
    #4 0x4793f8c in duckdb::StandardColumnData::~StandardColumnData() /root/duckdb/src/include/duckdb/storage/table/standard_column_data.hpp:17:7
    #5 0x47e0306 in void __gnu_cxx::new_allocator<duckdb::StandardColumnData>::destroy<duckdb::StandardColumnData>(duckdb::StandardColumnData*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/ext/new_allocator.h:152:10
    #6 0x47e00c6 in void std::allocator_traits<std::allocator<duckdb::StandardColumnData> >::destroy<duckdb::StandardColumnData>(std::allocator<duckdb::StandardColumnData>&, duckdb::StandardColumnData*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/alloc_traits.h:496:8
    #7 0x47df403 in std::_Sp_counted_ptr_inplace<duckdb::StandardColumnData, std::allocator<duckdb::StandardColumnData>, (__gnu_cxx::_Lock_policy)2>::_M_dispose() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/shared_ptr_base.h:557:2
    #8 0x219d55c in std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/shared_ptr_base.h:155:6
    #9 0x219d389 in std::__shared_count<(__gnu_cxx::_Lock_policy)2>::~__shared_count() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/shared_ptr_base.h:730:11
    #10 0x482b43c in std::__shared_ptr<duckdb::ColumnData, (__gnu_cxx::_Lock_policy)2>::~__shared_ptr() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/shared_ptr_base.h:1169:31
    #11 0x47650d8 in std::shared_ptr<duckdb::ColumnData>::~shared_ptr() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/shared_ptr.h:103:11
    #12 0x4811a30 in void std::_Destroy<std::shared_ptr<duckdb::ColumnData> >(std::shared_ptr<duckdb::ColumnData>*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/stl_construct.h:98:19
    #13 0x481197a in void std::_Destroy_aux<false>::__destroy<std::shared_ptr<duckdb::ColumnData>*>(std::shared_ptr<duckdb::ColumnData>*, std::shared_ptr<duckdb::ColumnData>*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/stl_construct.h:108:6
    #14 0x4811904 in void std::_Destroy<std::shared_ptr<duckdb::ColumnData>*>(std::shared_ptr<duckdb::ColumnData>*, std::shared_ptr<duckdb::ColumnData>*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/stl_construct.h:136:7
    #15 0x4811598 in void std::_Destroy<std::shared_ptr<duckdb::ColumnData>*, std::shared_ptr<duckdb::ColumnData> >(std::shared_ptr<duckdb::ColumnData>*, std::shared_ptr<duckdb::ColumnData>*, std::allocator<std::shared_ptr<duckdb::ColumnData> >&) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/stl_construct.h:206:7
    #16 0x476d49b in std::vector<std::shared_ptr<duckdb::ColumnData>, std::allocator<std::shared_ptr<duckdb::ColumnData> > >::~vector() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/stl_vector.h:677:2
    #17 0x46633ad in duckdb::RowGroup::~RowGroup() /root/duckdb/src/storage/table/row_group.cpp:81:1
    #18 0x4663418 in duckdb::RowGroup::~RowGroup() /root/duckdb/src/storage/table/row_group.cpp:80:23
    #19 0x47b1808 in std::default_delete<duckdb::SegmentBase>::operator()(duckdb::SegmentBase*) const /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/unique_ptr.h:81:2
    #20 0x475cb11 in std::unique_ptr<duckdb::SegmentBase, std::default_delete<duckdb::SegmentBase> >::~unique_ptr() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/unique_ptr.h:292:4
    #21 0x476c5fc in duckdb::SegmentNode::~SegmentNode() /root/duckdb/src/include/duckdb/storage/table/segment_tree.hpp:20:8
    #22 0x47aae70 in void std::_Destroy<duckdb::SegmentNode>(duckdb::SegmentNode*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/stl_construct.h:98:19
    #23 0x47aadba in void std::_Destroy_aux<false>::__destroy<duckdb::SegmentNode*>(duckdb::SegmentNode*, duckdb::SegmentNode*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/stl_construct.h:108:6
    #24 0x47aad44 in void std::_Destroy<duckdb::SegmentNode*>(duckdb::SegmentNode*, duckdb::SegmentNode*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/stl_construct.h:136:7
    #25 0x47aa9d8 in void std::_Destroy<duckdb::SegmentNode*, duckdb::SegmentNode>(duckdb::SegmentNode*, duckdb::SegmentNode*, std::allocator<duckdb::SegmentNode>&) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/stl_construct.h:206:7
    #26 0x475dafb in std::vector<duckdb::SegmentNode, std::allocator<duckdb::SegmentNode> >::~vector() /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/stl_vector.h:677:2
    #27 0x475b508 in duckdb::SegmentTree::~SegmentTree() /root/duckdb/src/include/duckdb/storage/table/segment_tree.hpp:27:7
    #28 0x484136e in void __gnu_cxx::new_allocator<duckdb::SegmentTree>::destroy<duckdb::SegmentTree>(duckdb::SegmentTree*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/ext/new_allocator.h:152:10
    #29 0x4841216 in void std::allocator_traits<std::allocator<duckdb::SegmentTree> >::destroy<duckdb::SegmentTree>(std::allocator<duckdb::SegmentTree>&, duckdb::SegmentTree*) /usr/bin/../lib/gcc/x86_64-linux-gnu/9/../../../../include/c++/9/bits/alloc_traits.h:496:8

previously allocated by thread T0 here:
    #0 0x203d37d in operator new(unsigned long) (/root/bin_original_asan/usr/local/bin/duckdb+0x203d37d)
    #1 0x47645fc in std::unique_ptr<duckdb::UpdateSegment, std::default_delete<duckdb::UpdateSegment> > duckdb::make_unique<duckdb::UpdateSegment, duckdb::ColumnData&>(duckdb::ColumnData&) /root/duckdb/src/include/duckdb/common/helper.hpp:41:23
    #2 0x461c34e in duckdb::ColumnData::Update(duckdb::TransactionData, unsigned long, duckdb::Vector&, long*, unsigned long) /root/duckdb/src/storage/table/column_data.cpp:324:13
    #3 0x46a9bd9 in duckdb::StandardColumnData::Update(duckdb::TransactionData, unsigned long, duckdb::Vector&, long*, unsigned long) /root/duckdb/src/storage/table/standard_column_data.cpp:117:14
    #4 0x46789a3 in duckdb::RowGroup::Update(duckdb::TransactionData, duckdb::DataChunk&, long*, unsigned long, unsigned long, std::vector<duckdb::PhysicalIndex, std::allocator<duckdb::PhysicalIndex> > const&) /root/duckdb/src/storage/table/row_group.cpp:652:27
    #5 0x4697ad1 in duckdb::RowGroupCollection::Update(duckdb::TransactionData, long*, std::vector<duckdb::PhysicalIndex, std::allocator<duckdb::PhysicalIndex> > const&, duckdb::DataChunk&) /root/duckdb/src/storage/table/row_group_collection.cpp:454:14
    #6 0x48b4306 in duckdb::LocalStorage::Update(duckdb::DataTable*, duckdb::Vector&, std::vector<duckdb::PhysicalIndex, std::allocator<duckdb::PhysicalIndex> > const&, duckdb::DataChunk&) /root/duckdb/src/storage/local_storage.cpp:483:23
    #7 0x48b3b96 in duckdb::DataTable::Update(duckdb::TableCatalogEntry&, duckdb::ClientContext&, duckdb::Vector&, std::vector<duckdb::PhysicalIndex, std::allocator<duckdb::PhysicalIndex> > const&, duckdb::DataChunk&) /root/duckdb/src/storage/data_table.cpp:1114:17
    #8 0x7429764 in duckdb::PhysicalUpdate::Sink(duckdb::ExecutionContext&, duckdb::GlobalSinkState&, duckdb::LocalSinkState&, duckdb::DataChunk&) const /root/duckdb/src/execution/operator/persistent/physical_update.cpp:123:9
    #9 0x41fcc6e in duckdb::PipelineExecutor::ExecutePushInternal(duckdb::DataChunk&, unsigned long) /root/duckdb/src/parallel/pipeline_executor.cpp:104:38
    #10 0x41fb0e2 in duckdb::PipelineExecutor::Execute(unsigned long) /root/duckdb/src/parallel/pipeline_executor.cpp:52:17
    #11 0x4294a9a in duckdb::PipelineTask::ExecuteTask(duckdb::TaskExecutionMode) /root/duckdb/src/parallel/pipeline.cpp:37:39
    #12 0x41db2b6 in duckdb::ExecutorTask::Execute(duckdb::TaskExecutionMode) /root/duckdb/src/parallel/executor_task.cpp:17:10
    #13 0x41eac06 in duckdb::Executor::ExecuteTask() /root/duckdb/src/parallel/executor.cpp:396:24
    #14 0x3e78281 in duckdb::ClientContext::ExecuteTaskInternal(duckdb::ClientContextLock&, duckdb::PendingQueryResult&) /root/duckdb/src/main/client_context.cpp:438:41
    #15 0x3ec6923 in duckdb::PendingQueryResult::ExecuteTaskInternal(duckdb::ClientContextLock&) /root/duckdb/src/main/pending_query_result.cpp:53:18
    #16 0x3e819fa in duckdb::PendingQueryResult::ExecuteInternal(duckdb::ClientContextLock&) /root/duckdb/src/main/pending_query_result.cpp:58:9
    #17 0x3e8d1d3 in duckdb::PendingQueryResult::Execute() /root/duckdb/src/main/pending_query_result.cpp:70:9
    #18 0x3ea7187 in duckdb::PreparedStatement::Execute(std::vector<duckdb::Value, std::allocator<duckdb::Value> >&, bool) /root/duckdb/src/main/prepared_statement.cpp:73:18
    #19 0x2176817 in duckdb_shell_sqlite3_print_duckbox /root/duckdb/tools/sqlite3_api_wrapper/sqlite3_api_wrapper.cpp:237:35
    #20 0x212d962 in exec_prepared_stmt /root/duckdb/tools/shell/shell.c:12897:16
    #21 0x2095cab in shell_exec /root/duckdb/tools/shell/shell.c:13232:7
    #22 0x213958f in runOneSqlLine /root/duckdb/tools/shell/shell.c:20068:8
    #23 0x2098a3f in process_input /root/duckdb/tools/shell/shell.c:20186:17
    #24 0x205efe8 in main /root/duckdb/tools/shell/shell.c:21007:12
    #25 0x7f371ca23082 in __libc_start_main /build/glibc-SzIz7B/glibc-2.31/csu/../csu/libc-start.c:308:16

SUMMARY: AddressSanitizer: heap-use-after-free /root/duckdb/src/storage/table/update_segment.cpp:752:37 in void duckdb::MergeUpdateLoopInternal<int, int, duckdb::ExtractStandardEntry>(duckdb::UpdateInfo*, int*, duckdb::UpdateInfo*, int*, long*, unsigned long, duckdb::SelectionVector const&)
Shadow bytes around the buggy address:
  0x0c22800053c0: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c22800053d0: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c22800053e0: fa fa fa fa fa fa fa fa fd fd fd fd fd fd fd fd
  0x0c22800053f0: fd fd fd fd fd fd fd fd fd fd fd fd fd fd fd fd
  0x0c2280005400: fd fd fd fd fd fd fd fd fa fa fa fa fa fa fa fa
=>0x0c2280005410:[fd]fd fd fd fd fd fd fd fd fd fd fd fd fd fd fd
  0x0c2280005420: fd fd fd fd fd fd fd fd fd fd fd fd fd fd fa fa
  0x0c2280005430: fa fa fa fa fa fa fa fa fd fd fd fd fd fd fd fd
  0x0c2280005440: fd fd fd fd fd fd fd fd fd fd fd fd fd fd fd fd
  0x0c2280005450: fd fd fd fd fd fd fa fa fa fa fa fa fa fa fa fa
  0x0c2280005460: fd fd fd fd fd fd fd fd fd fd fd fd fd fd fd fd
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
==1308==ABORTING
*/