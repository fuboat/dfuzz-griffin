CREATE TABLE t1 (a geometry NOT NULL, SPATIAL (a));
INSERT INTO t1 VALUES (ST_GeomFromText("LINESTRING(100 100, 200 200, 300 300)"));
check table t1;
HANDLER t1 OPEN;
HANDLER t1 READ a NEXT;
HANDLER t1 READ a PREV;

/*
#0 0x7f3d8e70300b (gsignal+0xcb)
#1 0x7f3d8e6e2859 (abort+0x12b)
#2 0x19156f7 (_Z23ut_dbg_assertion_failedPKcS0_m+0xe7)
#3 0x17b6bd5 (_Z24page_dir_find_owner_slotPKh+0x255)
#4 0x19565ff (_ZL17page_rec_get_prevPh+0x3f)
#5 0x195776c (_Z21btr_pcur_move_to_prevP10btr_pcur_tP5mtr_t+0xbc)
#6 0x185fa01 (_Z15row_search_mvccPh15page_cur_mode_tP14row_prebuilt_tmm+0x2921)
#7 0x16c57d5 (_ZN11ha_innobase13general_fetchEPhjj+0xe5)
#8 0x824b2f (_ZN7handler13ha_index_prevEPh+0x9f)
#9 0x1237011 (_ZN20Sql_cmd_handler_read7executeEP3THD+0xeb1)
#10 0x128318f (_Z21mysql_execute_commandP3THDb+0x498f)
#11 0x127d67b (_Z11mysql_parseP3THDP12Parser_state+0x70b)
#12 0x127b02c (_Z16dispatch_commandP3THDPK8COM_DATA19enum_server_command+0x1fdc)
#13 0x127c79b (_Z10do_commandP3THD+0x3eb)
#14 0x13e27c4 (handle_connection+0x2c4)
#15 0x1b77cc0 (pfs_spawn_thread+0x180)
#16 0x7f3d8efc6609 (start_thread+0xd9)
#17 0x7f3d8e7df133 (clone+0x43)
*/