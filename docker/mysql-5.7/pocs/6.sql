CREATE TABLE a2 (col64 INT, col52 INT, col42 INT AS (col64 + col52), col44 INT, KEY a2 (col42) ) ENGINE=InnoDB DEFAULT CHARSET=latin1;
ALTER TABLE a2 ADD FOREIGN KEY (col44) REFERENCES a2(col44);
ALTER TABLE a2 DROP COLUMN col42, ALGORITHM=INPLACE;

/*
#0 0x1715ed1 (_ZN11ha_innobase26commit_inplace_alter_tableEP5TABLEP18Alter_inplace_infob+0x3311)
#1 0x1348ba8 (_Z17mysql_alter_tableP3THDPKcS2_P24st_ha_create_informationP10TABLE_LISTP10Alter_info+0x8368)
#2 0x14e655d (_ZN19Sql_cmd_alter_table7executeEP3THD+0x5ed)
#3 0x128318f (_Z21mysql_execute_commandP3THDb+0x498f)
#4 0x127d67b (_Z11mysql_parseP3THDP12Parser_state+0x70b)
#5 0x127b02c (_Z16dispatch_commandP3THDPK8COM_DATA19enum_server_command+0x1fdc)
#6 0x127c79b (_Z10do_commandP3THD+0x3eb)
#7 0x13e27c4 (handle_connection+0x2c4)
#8 0x1b77cc0 (pfs_spawn_thread+0x180)
#9 0x7f6336947609 (start_thread+0xd9)
#10 0x7f6336160133 (clone+0x43)
*/