CREATE TABLESPACE s1 ADD DATAFILE 's1.ibd';
CREATE TABLE t1 (a INT, d INT)
ENGINE = InnoDB
TABLESPACE=`s1`
  PARTITION BY RANGE(a) SUBPARTITION BY KEY(d) (
    PARTITION onethousands VALUES LESS THAN (2000)
      TABLESPACE=`innodb_file_per_table`
      (SUBPARTITION subpart23 TABLESPACE = `s1`,
       SUBPARTITION subpart24));
RENAME TABLE t1 TO noexist.t1;
RENAME TABLE t1 TO noexist.t1;

/*
#0 0x7f3facb7200b (gsignal+0xcb)
#1 0x7f3facb51859 (abort+0x12b)
#2 0x19156f7 (_Z23ut_dbg_assertion_failedPKcS0_m+0xe7)
#3 0x19c6a49 (_Z23dict_table_add_to_cacheP12dict_table_tmP16mem_block_info_t+0x9e9)
#4 0x19f200c (_ZL19dict_load_table_oneR12table_name_tb17dict_err_ignore_tRSt5dequeIPKc12ut_allocatorIS4_EE+0x199c)
#5 0x19f0091 (_Z15dict_load_tablePKcb17dict_err_ignore_t+0x201)
#6 0x19c579d (_Z23dict_table_open_on_namePKcmm17dict_err_ignore_t+0x30d)
#7 0x1835ee9 (_Z27row_drop_database_for_mysqlPKcP5trx_tPm+0x1c9)
#8 0x16d1482 (_ZN11ha_innobase12delete_tableEPKc+0x4e2)
#9 0x822c28 (_Z15ha_delete_tableP3THDP10handlertonPKcS4_S4_b+0x488)
#10 0x13363a7 (_Z23mysql_rm_table_no_locksP3THDP10TABLE_LISTbbbb+0xdf7)
#11 0x121a4dc (_Z11mysql_rm_dbP3THDRK25st_mysql_const_lex_stringbb+0xebc)
#12 0x1286078 (_Z21mysql_execute_commandP3THDb+0x7878)
#13 0x127d67b (_Z11mysql_parseP3THDP12Parser_state+0x70b)
#14 0x127b02c (_Z16dispatch_commandP3THDPK8COM_DATA19enum_server_command+0x1fdc)
#15 0x127c79b (_Z10do_commandP3THD+0x3eb)
#16 0x13e27c4 (handle_connection+0x2c4)
#17 0x1b77cc0 (pfs_spawn_thread+0x180)
#18 0x7f3fad435609 (start_thread+0xd9)
#19 0x7f3facc4e133 (clone+0x43)
*/