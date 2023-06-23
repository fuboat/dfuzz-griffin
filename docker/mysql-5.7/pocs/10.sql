CREATE TABLE t1 (c1 VARCHAR(100)) ENGINE = INNODB;
CREATE TABLESPACE s1 ADD DATAFILE 's1.ibd' ENGINE InnoDB;

ALTER TABLE t1 DISCARD TABLESPACE;
ALTER TABLE t1 TABLESPACE=s1;
ALTER TABLE t1 ADD COLUMN b INT;


/*
[force_exit_all] #0 0x17957f0 (_ZN5mtr_t12x_lock_spaceEmPKcm+0x170)
[force_exit_all] #1 0x1a3da49 (_Z19fseg_create_generalmmmmP5mtr_t+0x59)
[force_exit_all] #2 0x1925dfd (_Z10btr_createmmRK11page_size_tmP12dict_index_tPK12btr_create_tP5mtr_t+0x5d)
[force_exit_all] #3 0x19bd735 (_Z22dict_create_index_stepP9que_thr_t+0x14f5)
[force_exit_all] #4 0x17dc8da (_Z15que_run_threadsP9que_thr_t+0x63a)
[force_exit_all] #5 0x1816bc7 (_Z22row_merge_create_indexP5trx_tP12dict_table_tPK11index_def_tPK16dict_add_v_col_t+0x2b7)
[force_exit_all] #6 0x170da25 (_ZL32prepare_inplace_alter_table_dictP18Alter_inplace_infoPK5TABLES3_PKcmmmbb+0x2775)
[force_exit_all] #7 0x1709164 (_ZN11ha_innobase27prepare_inplace_alter_tableEP5TABLEP18Alter_inplace_info+0x49a4)
[force_exit_all] #8 0x134892b (_Z17mysql_alter_tableP3THDPKcS2_P24st_ha_create_informationP10TABLE_LISTP10Alter_info+0x80eb)
[force_exit_all] #9 0x14e655d (_ZN19Sql_cmd_alter_table7executeEP3THD+0x5ed)
[force_exit_all] #10 0x128318f (_Z21mysql_execute_commandP3THDb+0x498f)
[force_exit_all] #11 0x127d67b (_Z11mysql_parseP3THDP12Parser_state+0x70b)
[force_exit_all] #12 0x127b02c (_Z16dispatch_commandP3THDPK8COM_DATA19enum_server_command+0x1fdc)
[force_exit_all] #13 0x127c79b (_Z10do_commandP3THD+0x3eb)
[force_exit_all] #14 0x13e27c4 (handle_connection+0x2c4)
[force_exit_all] #15 0x1b77cc0 (pfs_spawn_thread+0x180)
[force_exit_all] #16 0x7f915b500609 (start_thread+0xd9)
[force_exit_all] #17 0x7f915ad19133 (clone+0x43)
*/