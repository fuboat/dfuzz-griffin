--- 使用 mysql 客户端（例如 /usr/local/mysql/bin/mysql) 连接到数据库

create table t1(a int not null, d char(12));
SET @my_var = NULL;
set @@session.autocommit=(SELECT CAST(@my_var AS SIGNED) FROM t1);
drop table t1;

-- 关闭当前 client
-- 重新启动一个新的 client
-- 执行下面的语句

create table t1(a int not null, d char(12));
SET @my_var = NULL;
set @@session.autocommit=(SELECT CAST(@my_var AS SIGNED) FROM t1);

/*
#0 0x7ff3f458c00b (gsignal+0xcb)
#1 0x7ff3f456b859 (abort+0x12b)
#2 0x19156f7 (_Z23ut_dbg_assertion_failedPKcS0_m+0xe7)
#3 0x1900648 (_ZL13trx_start_lowP5trx_tb+0xf18)
#4 0x185da15 (_Z15row_search_mvccPh15page_cur_mode_tP14row_prebuilt_tmm+0x935)
#5 0x16c515c (_ZN11ha_innobase10index_readEPhPKhj16ha_rkey_function+0x79c)
#6 0x16c5ba0 (_ZN11ha_innobase11index_firstEPh+0x50)
#7 0x16c5e85 (_ZN11ha_innobase8rnd_nextEPh+0x65)
#8 0x8239f2 (_ZN7handler11ha_rnd_nextEPh+0x102)
#9 0x116d2c0 (_Z13rr_sequentialP11READ_RECORD+0x40)
#10 0x1229b1e (_Z10sub_selectP4JOINP7QEP_TABb+0x37e)
#11 0x1223c3c (_ZN4JOIN4execEv+0x52c)
#12 0x10bd7f6 (_ZN30subselect_single_select_engine4execEv+0x3b6)
#13 0x10b09dc (_ZN14Item_subselect4execEv+0x3dc)
#14 0x10b3575 (_ZN24Item_singlerow_subselect7val_intEv+0x45)
#15 0x13853ad (_ZN15Sys_var_typelib8do_checkEP3THDP7set_var+0x7d)
#16 0x1187e61 (_ZN7sys_var5checkEP3THDP7set_var+0x51)
#17 0x1189f87 (_ZN7set_var5checkEP3THD+0x287)
#18 0x1189979 (_Z17sql_set_variablesP3THDP4ListI12set_var_baseE+0x59)
#19 0x1285531 (_Z21mysql_execute_commandP3THDb+0x6d31)
#20 0x127d67b (_Z11mysql_parseP3THDP12Parser_state+0x70b)
#21 0x127b02c (_Z16dispatch_commandP3THDPK8COM_DATA19enum_server_command+0x1fdc)
#22 0x127c79b (_Z10do_commandP3THD+0x3eb)
#23 0x13e27c4 (handle_connection+0x2c4)
#24 0x1b77cc0 (pfs_spawn_thread+0x180)
#25 0x7ff3f4e4f609 (start_thread+0xd9)
#26 0x7ff3f4668133 (clone+0x43)
*/