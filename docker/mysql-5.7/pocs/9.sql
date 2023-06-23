INSTALL PLUGIN example SONAME 'ha_example.so';
CREATE TABLE format (d VARCHAR(100)) ENGINE = EXAMPLE;
SELECT * FROM format;
UNINSTALL PLUGIN example;
SET @@sql_mode='NO_ZERO_IN_DATE';
ALTER TABLE format ADD name DATETIME DEFAULT '2012-02-00';

/*
[force_exit_all] #0 0x7f9d081c2710 -- no symbol name found
[force_exit_all] #1 0x81e3f8 (_Z15get_new_handlerP11TABLE_SHAREP11st_mem_rootP10handlerton+0x168)
[force_exit_all] #2 0x133be12 (_Z18mysql_rename_tableP10handlertonPKcS2_S2_S2_j+0x122)
[force_exit_all] #3 0x13485e7 (_Z17mysql_alter_tableP3THDPKcS2_P24st_ha_create_informationP10TABLE_LISTP10Alter_info+0x7da7)
[force_exit_all] #4 0x14e655d (_ZN19Sql_cmd_alter_table7executeEP3THD+0x5ed)
[force_exit_all] #5 0x128318f (_Z21mysql_execute_commandP3THDb+0x498f)
[force_exit_all] #6 0x127d67b (_Z11mysql_parseP3THDP12Parser_state+0x70b)
[force_exit_all] #7 0x127b02c (_Z16dispatch_commandP3THDPK8COM_DATA19enum_server_command+0x1fdc)
[force_exit_all] #8 0x127c79b (_Z10do_commandP3THD+0x3eb)
[force_exit_all] #9 0x13e27c4 (handle_connection+0x2c4)
[force_exit_all] #10 0x1b77cc0 (pfs_spawn_thread+0x180)
[force_exit_all] #11 0x7f9d13478609 (start_thread+0xd9)
[force_exit_all] #12 0x7f9d12c91133 (clone+0x43)
*/