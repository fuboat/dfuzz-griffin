CREATE TABLE x ( x INT PRIMARY KEY CHECK ( CASE WHEN x = ( SELECT x FROM x WHERE ( 'x' ) GROUP BY x HAVING x ( ) > 1 OR x ( x ) = x ( x ) ) THEN 'x' WHEN x > 1 OR CASE WHEN ( SELECT 1 FROM ( SELECT x ( x ( x ) , x ) ISNULL FROM x ORDER BY - x , x ) AS x WHERE x = 'x' OR x ( x ( ) ) = x OR x = 'x' GROUP BY x , x , x ) THEN ( - x ( 1 ) ) ELSE ( 1 * x ) END AND - x ( 1 ) >= x OR ( SELECT x FROM ( SELECT x ) AS x WHERE x = ( SELECT x FROM x AS x JOIN x ON ( ( ( SELECT x ( x , CASE WHEN 1 THEN 'x' WHEN x = 1 AND x ( 1.000000 ) AND x = 1 AND x = 1 OR x = 1 AND ( x = 1 OR x = 1 OR x = 1 ) THEN 'x' ELSE 'x' END , CASE 1 WHEN 1 THEN 'x' WHEN 1 THEN 'x' ELSE 'x' END ) , 1 , 'x' ) ) , 1 ) = x WHERE ( - 'x' >= x AND x = 1 * 1 ) ) ) THEN 'x' ELSE 'x' END ) ) ;
 INSERT INTO x ( x ) VALUES ( 78 ) ;
/*
[force_exit_all] #0 0x87936b (sslr_qst_get+0x65b)
[force_exit_all] #1 0x75ba77 (code_vec_run_1+0xe97)
[force_exit_all] #2 0x7af051 (qn_input+0x3c1)
[force_exit_all] #3 0x7c328a (qr_subq_exec+0x94a)
[force_exit_all] #4 0x7e296c (trig_call_1+0x29c)
[force_exit_all] #5 0x7e2dcb (trig_call+0x12b)
[force_exit_all] #6 0x7e38fa (trig_wrapper+0x1ba)
[force_exit_all] #7 0x7b6ab7 (insert_node_input+0xb7)
[force_exit_all] #8 0x7af05e (qn_input+0x3ce)
[force_exit_all] #9 0x7af05e (qn_input+0x3ce)
[force_exit_all] #10 0x7c1be9 (qr_dml_array_exec+0x839)
[force_exit_all] #11 0x7ce602 (sf_sql_execute+0x15d2)
[force_exit_all] #12 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #13 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #14 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #15 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #16 0x7f9292052609 (start_thread+0xd9)
[force_exit_all] #17 0x7f9291e22133 (clone+0x43)
*/
