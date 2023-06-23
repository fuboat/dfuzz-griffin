CREATE  TABLE table0 ( v0 BOOL, v1 VARCHAR(255), v2 DECIMAL, v3 FLOAT, v4 DECIMAL, v5 FLOAT, v6 INT, v7 INT, v8 DATE, v9 BOOL);
select  
  subq_1.c3 as c0
from 
  (select  
        subq_0.c4 as c3, 
        (select  
            subq_0.c0 as c0
            from 
            table0 as ref_1) as c9
      from 
        (select  
              (select v6 from table0)
                 as c0, 
              ref_0.v5 as c3, 
              92 as c4
            from 
              table0 as ref_0) as subq_0
      where subq_0.c0 is not NULL) as subq_1;

/*
#0 0x10be777 (_ZNK30subselect_single_select_engine25upper_select_const_tablesEv+0x27)
#1 0x10b17d8 (_ZN14Item_subselect18update_used_tablesEv+0x58)
#2 0x8ce785 (_ZN9Item_func18update_used_tablesEv+0x75)
#3 0x1266e4f (_ZL26build_equal_items_for_condP3THDP4ItemPS2_P10COND_EQUALb+0x9ff)
#4 0x126609c (_Z17build_equal_itemsP3THDP4ItemPS2_P10COND_EQUALbP4ListI10TABLE_LISTEPS5_+0x5c)
#5 0x1254c60 (_Z13optimize_condP3THDPP4ItemPP10COND_EQUALP4ListI10TABLE_LISTEPNS1_11cond_resultE+0x5a0)
#6 0x124df27 (_ZN4JOIN8optimizeEv+0x8c7)
#7 0x12ef656 (_ZN13st_select_lex8optimizeEP3THD+0x66)
#8 0x12ef453 (_Z12handle_queryP3THDP3LEXP12Query_resultyy+0x3c3)
#9 0x128aba8 (_ZL21execute_sqlcom_selectP3THDP10TABLE_LIST+0x628)
#10 0x1282ccc (_Z21mysql_execute_commandP3THDb+0x44cc)
#11 0x127d67b (_Z11mysql_parseP3THDP12Parser_state+0x70b)
#12 0x127b02c (_Z16dispatch_commandP3THDPK8COM_DATA19enum_server_command+0x1fdc)
#13 0x127c79b (_Z10do_commandP3THD+0x3eb)
#14 0x13e27c4 (handle_connection+0x2c4)
#15 0x1b77cc0 (pfs_spawn_thread+0x180)
#16 0x7f2b8514a609 (start_thread+0xd9)
#17 0x7f2b84963133 (clone+0x43)
*/