SELECT (WITH x(x) AS (SELECT 1) SELECT x FROM x WHERE x IN (SELECT 1 FROM x WHERE 3306 IN (SELECT '%a' FROM (SELECT * FROM x WHERE x IN (AVG((SELECT x FROM x)))) AS x)));

/*
#0  0x0000000000f919fb in Query_expression::optimize(THD*, TABLE*, bool, bool) ()
#1  0x000000000125a2b0 in Item_subselect::exec(THD*) ()
#2  0x000000000125857e in Item_singlerow_subselect::val_decimal(my_decimal*) ()
#3  0x000000000126d8f6 in Item_sum_sum::add() ()
#4  0x000000000126da03 in Item_sum_avg::add() ()
#5  0x0000000001429cf8 in AggregateIterator::Read() ()
#6  0x0000000000f92b10 in Query_expression::ExecuteIteratorQuery(THD*) ()
#7  0x0000000000f92eb0 in Query_expression::execute(THD*) ()
#8  0x0000000000f11b7b in Sql_cmd_dml::execute_inner(THD*) ()
#9  0x0000000000f1caef in Sql_cmd_dml::execute(THD*) ()
#10 0x0000000000eb7055 in mysql_execute_command(THD*, bool) ()
#11 0x0000000000ebaacb in dispatch_sql_command(THD*, Parser_state*) ()
#12 0x0000000000ebc9ec in dispatch_command(THD*, COM_DATA const*, enum_server_command) ()
#13 0x0000000000ebd42b in do_command(THD*) ()
#14 0x000000000101e628 in handle_connection ()
#15 0x00000000029253e4 in pfs_spawn_thread ()
#16 0x00007ff0f7bb01da in start_thread () from target:/lib64/libpthread.so.0
#17 0x00007ff0f615ee73 in clone () from target:/lib64/libc.so.6
*/