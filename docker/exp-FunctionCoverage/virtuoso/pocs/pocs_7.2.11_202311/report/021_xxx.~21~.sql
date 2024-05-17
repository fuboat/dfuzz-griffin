CREATE TABLE v0 ( v2 INTEGER UNIQUE , v1 INTEGER CHECK ( COALESCE ( v1 ) = v2 ) ) ; 
  INSERT INTO v0 ( v1 ) VALUES ( 2 ) ; 
  CREATE TABLE v3 ( v4 VARCHAR ( 255 ) ) ; 
  SELECT '%password%' FROM v3 LEFT JOIN v0 ON v3 . v4 = v0 . v2 GROUP BY COALESCE ( v2 ) , v1 , v1 ; 
/*
[force_exit_all] #0 0x878b3b (dc_elt_size+0x1b)
[force_exit_all] #1 0x426880 (gb_values+0x140)
[force_exit_all] #2 0x44184a (setp_chash_fill_1i_d+0x1fa)
[force_exit_all] #3 0x442614 (setp_chash_fill+0x2c4)
[force_exit_all] #4 0x63bd87 (setp_node_run+0xa7)
[force_exit_all] #5 0x63cc23 (setp_node_input+0x33)
[force_exit_all] #6 0x7af05e (qn_input+0x3ce)
[force_exit_all] #7 0x7af78f (qn_ts_send_output+0x23f)
[force_exit_all] #8 0x7b59cb (table_source_input_unique+0x67b)
[force_exit_all] #9 0x7af05e (qn_input+0x3ce)
[force_exit_all] #10 0x7af78f (qn_ts_send_output+0x23f)
[force_exit_all] #11 0x7b509e (table_source_input+0x16ee)
[force_exit_all] #12 0x7af05e (qn_input+0x3ce)
[force_exit_all] #13 0x44c979 (chash_fill_input+0x589)
[force_exit_all] #14 0x5370af (hash_fill_node_input+0xef)
[force_exit_all] #15 0x7af05e (qn_input+0x3ce)
[force_exit_all] #16 0x7af4c6 (qn_send_output+0x236)
[force_exit_all] #17 0x8214bd (set_ctr_vec_input+0x99d)
[force_exit_all] #18 0x7af05e (qn_input+0x3ce)
[force_exit_all] #19 0x7c084b (qr_exec+0x11db)
[force_exit_all] #20 0x7ce1d6 (sf_sql_execute+0x11a6)
[force_exit_all] #21 0x7cecde (sf_sql_execute_w+0x17e)
[force_exit_all] #22 0x7d799d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #23 0xe214bc (future_wrapper+0x3fc)
[force_exit_all] #24 0xe28dbe (_thread_boot+0x11e)
[force_exit_all] #25 0x7fb4b3c2f609 (start_thread+0xd9)
[force_exit_all] #26 0x7fb4b39ff133 (clone+0x43)
*/
