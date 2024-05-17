 CREATE TABLE v2 ( v3 INTEGER ) ; 
 SELECT * FROM v2 LEFT JOIN v2 AS constraintdef ON v2 . v3 = v2 . v3 AND contains ( v3 , 'A/B-move/C-move' ) ; 
/*
[force_exit_all] #0 0x6f69ac (sqlo_tb_col_preds+0x8fc)
[force_exit_all] #1 0x70193e (sqlo_place_table+0x104e)
[force_exit_all] #2 0x7078f2 (sqlo_leaves+0x142)
[force_exit_all] #3 0x708714 (sqlo_layout_sort_tables+0x204)
[force_exit_all] #4 0x70afc2 (sqlo_layout_1+0xcb2)
[force_exit_all] #5 0x70ad2c (sqlo_layout_1+0xa1c)
[force_exit_all] #6 0x6eadab (sqlo_layout+0x5fb)
[force_exit_all] #7 0x70eb45 (sqlo_top_2+0x335)
[force_exit_all] #8 0x70e4a5 (sqlo_top_1+0x135)
[force_exit_all] #9 0x70ffa6 (sqlo_top_select+0x156)
[force_exit_all] #10 0x6b9b6f (sql_stmt_comp+0x8bf)
[force_exit_all] #11 0x6bc9d2 (sql_compile_1+0x1a62)
[force_exit_all] #12 0x7cba60 (stmt_set_query+0x340)
[force_exit_all] #13 0x7cd952 (sf_sql_execute+0x922)
[force_exit_all] #14 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #15 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #16 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #17 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #18 0x7fa6f455d609 (start_thread+0xd9)
[force_exit_all] #19 0x7fa6f432d133 (clone+0x43)
*/
