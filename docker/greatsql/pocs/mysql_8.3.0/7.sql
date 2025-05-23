SELECT (WITH x(x) AS (SELECT 1) SELECT 1 FROM x WHERE (SELECT * FROM ((SELECT 1 FROM x) ORDER BY x) AS x));

/*
#0  0x000000000117996b in Item_ident::fix_after_pullout(Query_block*, Query_block*) ()
#1  0x0000000001179a85 in Item_field::fix_after_pullout(Query_block*, Query_block*) ()
#2  0x0000000000ef5a44 in Query_block::merge_derived(THD*, Table_ref*) ()
#3  0x0000000000ef5c5e in Query_block::resolve_placeholder_tables(THD*, bool) ()
#4  0x0000000000f097e8 in Query_block::prepare(THD*, mem_root_deque<Item*>*) ()
#5  0x0000000000f9507d in Query_expression::prepare(THD*, Query_result*, mem_root_deque<Item*>*, unsigned long long, unsigned long long) ()
#6  0x000000000125b94d in Item_subselect::fix_fields(THD*, Item**) ()
#7  0x000000000125bab1 in Item_singlerow_subselect::fix_fields(THD*, Item**) ()
#8  0x00000000011fe38f in Item_func::fix_func_arg(THD*, Item**) ()
#9  0x00000000011fe507 in Item_func::fix_fields(THD*, Item**) ()
#10 0x0000000000ef34da in Query_block::setup_conds(THD*) ()
#11 0x0000000000f0942a in Query_block::prepare(THD*, mem_root_deque<Item*>*) ()
#12 0x0000000000f9507d in Query_expression::prepare(THD*, Query_result*, mem_root_deque<Item*>*, unsigned long long, unsigned long long) ()
#13 0x000000000125b94d in Item_subselect::fix_fields(THD*, Item**) ()
#14 0x000000000125bab1 in Item_singlerow_subselect::fix_fields(THD*, Item**) ()
#15 0x0000000000e0a03a in setup_fields(THD*, unsigned long, bool, bool, bool, mem_root_deque<Item*> const*, mem_root_deque<Item*>*, Bounds_checked_array<Item*>) ()
#16 0x0000000000f093bc in Query_block::prepare(THD*, mem_root_deque<Item*>*) ()
#17 0x0000000000f10c44 in Sql_cmd_select::prepare_inner(THD*) ()
#18 0x0000000000f11049 in Sql_cmd_dml::prepare(THD*) ()
#19 0x0000000000f1ca4c in Sql_cmd_dml::execute(THD*) ()
#20 0x0000000000eb7055 in mysql_execute_command(THD*, bool) ()
#21 0x0000000000ebaacb in dispatch_sql_command(THD*, Parser_state*) ()
#22 0x0000000000ebc9ec in dispatch_command(THD*, COM_DATA const*, enum_server_command) ()
#23 0x0000000000ebd42b in do_command(THD*) ()
#24 0x000000000101e628 in handle_connection ()
#25 0x00000000029253e4 in pfs_spawn_thread ()
#26 0x00007f9ee46c51da in start_thread () from target:/lib64/libpthread.so.0
#27 0x00007f9ee2c73e73 in clone () from target:/lib64/libc.so.6
*/