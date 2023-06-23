create table t1 (a date);
create function t1_min() returns int return (select min(a) from t1);
set @@session.autocommit=t1_min();
UPDATE t1 SET a=100;

/*
[force_exit_all] #0 0x7fd88948800b (gsignal+0xcb)
[force_exit_all] #1 0x7fd889467859 (abort+0x12b)
[force_exit_all] #2 0x19156f7 (_Z23ut_dbg_assertion_failedPKcS0_m+0xe7)
[force_exit_all] #3 0x17658b3 (_ZL29lock_rec_convert_impl_to_explPK11buf_block_tPKhP12dict_index_tPKm+0xce3)
[force_exit_all] #4 0x176705b (_Z34lock_clust_rec_read_check_and_lockmPK11buf_block_tPKhP12dict_index_tPKm9lock_modemP9que_thr_t+0x13b)
[force_exit_all] #5 0x1863670 (_ZL16sel_set_rec_lockP10btr_pcur_tPKhP12dict_index_tPKmmmP9que_thr_tP5mtr_t+0x160)
[force_exit_all] #6 0x185664c (_Z12row_sel_stepP9que_thr_t+0x1cfc)
[force_exit_all] #7 0x17dc760 (_Z15que_run_threadsP9que_thr_t+0x4c0)
[force_exit_all] #8 0x17dd9fe (_Z12que_eval_sqlP11pars_info_tPKcmP5trx_t+0x2ae)
[force_exit_all] #9 0x1a08921 (_ZL19dict_stats_exec_sqlP11pars_info_tPKcP5trx_t+0xf1)
[force_exit_all] #10 0x1a08b29 (_Z21dict_stats_drop_tablePKcPcm+0xd9)
[force_exit_all] #11 0x182f2be (_Z24row_drop_table_for_mysqlPKcP5trx_tbbP12dict_table_t+0x4ee)
[force_exit_all] #12 0x16d1424 (_ZN11ha_innobase12delete_tableEPKc+0x484)
[force_exit_all] #13 0x822c28 (_Z15ha_delete_tableP3THDP10handlertonPKcS4_S4_b+0x488)
[force_exit_all] #14 0x13363a7 (_Z23mysql_rm_table_no_locksP3THDP10TABLE_LISTbbbb+0xdf7)
[force_exit_all] #15 0x121a4dc (_Z11mysql_rm_dbP3THDRK25st_mysql_const_lex_stringbb+0xebc)
[force_exit_all] #16 0x1286078 (_Z21mysql_execute_commandP3THDb+0x7878)
[force_exit_all] #17 0x127d67b (_Z11mysql_parseP3THDP12Parser_state+0x70b)
[force_exit_all] #18 0x127b02c (_Z16dispatch_commandP3THDPK8COM_DATA19enum_server_command+0x1fdc)
[force_exit_all] #19 0x127c79b (_Z10do_commandP3THD+0x3eb)
[force_exit_all] #20 0x13e27c4 (handle_connection+0x2c4)
[force_exit_all] #21 0x1b77cc0 (pfs_spawn_thread+0x180)
[force_exit_all] #22 0x7fd889d4b609 (start_thread+0xd9)
[force_exit_all] #23 0x7fd889564133 (clone+0x43)
*/