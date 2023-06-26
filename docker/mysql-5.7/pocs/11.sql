CREATE TABLE t1(col1 VARCHAR(255) CHARACTER SET gbk, FULLTEXT(col1)) ENGINE = InnoDB;
create table `#mysql50#t1` (col1 int);
OPTIMIZE TABLE t1;
SELECT HEX(col1), CONVERT(col1 USING utf8) FROM t1 WHERE MATCH(col1) AGAINST(0x97C2206161616161 IN BOOLEAN MODE);

/*
[force_exit_all] #0 0x7fde686da00b (gsignal+0xcb)
[force_exit_all] #1 0x7fde686b9859 (abort+0x12b)
[force_exit_all] #2 0x19156f7 (_Z23ut_dbg_assertion_failedPKcS0_m+0xe7)
[force_exit_all] #3 0x16bf43f (_ZL20build_template_fieldP14row_prebuilt_tP12dict_index_tS2_P5TABLEPK5Fieldmm+0x5ef)
[force_exit_all] #4 0x16be1d4 (_ZN11ha_innobase14build_templateEb+0x504)
[force_exit_all] #5 0x16c4796 (_ZN11ha_innobase19change_active_indexEj+0x656)
[force_exit_all] #6 0x823793 (_ZN7handler13ha_index_initEjb+0x33)
[force_exit_all] #7 0x123176b (_ZL18join_ft_read_firstP7QEP_TAB+0x1ab)
[force_exit_all] #8 0x1229b1e (_Z10sub_selectP4JOINP7QEP_TABb+0x37e)
[force_exit_all] #9 0x1223c3c (_ZN4JOIN4execEv+0x52c)
[force_exit_all] #10 0x12ef4a1 (_Z12handle_queryP3THDP3LEXP12Query_resultyy+0x411)
[force_exit_all] #11 0x128aba8 (_ZL21execute_sqlcom_selectP3THDP10TABLE_LIST+0x628)
[force_exit_all] #12 0x1282ccc (_Z21mysql_execute_commandP3THDb+0x44cc)
[force_exit_all] #13 0x127d67b (_Z11mysql_parseP3THDP12Parser_state+0x70b)
[force_exit_all] #14 0x127b02c (_Z16dispatch_commandP3THDPK8COM_DATA19enum_server_command+0x1fdc)
[force_exit_all] #15 0x127c79b (_Z10do_commandP3THD+0x3eb)
[force_exit_all] #16 0x13e27c4 (handle_connection+0x2c4)
[force_exit_all] #17 0x1b77cc0 (pfs_spawn_thread+0x180)
[force_exit_all] #18 0x7fde68f9d609 (start_thread+0xd9)
[force_exit_all] #19 0x7fde687b6133 (clone+0x43)
*/