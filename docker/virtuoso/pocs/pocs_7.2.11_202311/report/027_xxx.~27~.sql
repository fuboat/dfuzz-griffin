CREATE TABLE v0 ( v1 BIGINT PRIMARY KEY CHECK ( 83136362.000000 >= -1 AND v1 < 0 ) , v2 INT ) ;
 CREATE VIEW v3 AS SELECT DISTINCT * FROM v0 WHERE v1 IN ( ( ( SELECT v1 FROM v0 WHERE v1 <= 54 GROUP BY 'x' ) / 0 ) ) AND v2 IN ( NULL , 25326541.000000 ) AND v2 >= 48 / -1 ;
 SELECT v1 FROM v3 WHERE -1 NOT IN ( 29 ) OR 'x' BETWEEN 'x' AND 91 ;
/*
[force_exit_all] #0 0x60d3fb (dv_compare+0x3b)
[force_exit_all] #1 0xc2c13b (cmp_vec_any+0x24b)
[force_exit_all] #2 0xc2d4ea (cmp_vec+0x12ba)
[force_exit_all] #3 0x754618 (code_vec_run_v+0x1368)
[force_exit_all] #4 0x7b86bb (end_node_input+0x13b)
[force_exit_all] #5 0x7af05e (qn_input+0x3ce)
[force_exit_all] #6 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #7 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #8 0x7af05e (qn_input+0x3ce)
[force_exit_all] #9 0x7af05e (qn_input+0x3ce)
[force_exit_all] #10 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #11 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #12 0x7af05e (qn_input+0x3ce)
[force_exit_all] #13 0x7c084b (qr_exec+0x11db)
[force_exit_all] #14 0x7ce1d6 (sf_sql_execute+0x11a6)
[force_exit_all] #15 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #16 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #17 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #18 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #19 0x7f1ba2721609 (start_thread+0xd9)
[force_exit_all] #20 0x7f1ba24f1133 (clone+0x43)
*/
