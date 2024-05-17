SELECT (WITH x AS (SELECT 1 UNION SELECT 693125120) SELECT 1 FROM x GROUP BY ROLLUP ((SELECT 1.500000 GROUP BY ROLLUP (1))));

/*
#0  0x0000000000e75b09 in change_to_use_tmp_fields_except_sums(mem_root_deque<Item*>*, THD*, Query_block*, Bounds_checked_array<Item*>, mem_root_deque<Item*>*, unsigned long) ()
#1  0x0000000000f18a7c in JOIN::make_tmp_tables_info() ()
#2  0x0000000000eaf022 in JOIN::optimize(bool) ()
#3  0x0000000000f12bc1 in Query_block::optimize(THD*, bool) ()
#4  0x0000000000f9190d in Query_expression::optimize(THD*, TABLE*, bool, bool) ()
#5  0x0000000000f12c23 in Query_block::optimize(THD*, bool) ()
#6  0x0000000000f9190d in Query_expression::optimize(THD*, TABLE*, bool, bool) ()
#7  0x0000000000f11ac4 in Sql_cmd_dml::execute_inner(THD*) ()
#8  0x0000000000f1caef in Sql_cmd_dml::execute(THD*) ()
#9  0x0000000000eb7055 in mysql_execute_command(THD*, bool) ()
#10 0x0000000000ebaacb in dispatch_sql_command(THD*, Parser_state*) ()
#11 0x0000000000ebc9ec in dispatch_command(THD*, COM_DATA const*, enum_server_command) ()
#12 0x0000000000ebd42b in do_command(THD*) ()
#13 0x000000000101e628 in handle_connection ()
#14 0x00000000029253e4 in pfs_spawn_thread ()
#15 0x00007f3520ae61da in start_thread () from target:/lib64/libpthread.so.0
#16 0x00007f351f094e73 in clone () from target:/lib64/libc.so.6
*/