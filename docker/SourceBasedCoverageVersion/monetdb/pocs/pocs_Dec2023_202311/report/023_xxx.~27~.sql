 CREATE TABLE v0 ( v1 REAL );
 SELECT ( NULL IN ( ( SELECT median ( 1 ) ) , ntile ( '<js>null</js>' ) OVER ( ) ) ) AS new_column FROM v0 ;  
/*
[force_exit_all] #0 0x7f2b90428355 (exp_bin+0x4725)
[force_exit_all] #1 0x7f2b9043ad66 (rel2bin_project+0x496)
[force_exit_all] #2 0x7f2b9042da39 (subrel_bin+0xc99)
[force_exit_all] #3 0x7f2b9042e7e6 (subrel_bin+0x1a46)
[force_exit_all] #4 0x7f2b9042e42c (subrel_bin+0x168c)
[force_exit_all] #5 0x7f2b9043aac9 (rel2bin_project+0x1f9)
[force_exit_all] #6 0x7f2b9042da39 (subrel_bin+0xc99)
[force_exit_all] #7 0x7f2b9042cc39 (output_rel_bin+0xb9)
[force_exit_all] #8 0x7f2b90477f1f (backend_dumpstmt_body+0x2cf)
[force_exit_all] #9 0x7f2b90477b62 (backend_dumpstmt+0x192)
[force_exit_all] #10 0x7f2b904153ac (SQLparser+0xe4c)
[force_exit_all] #11 0x7f2b90413cbc (SQLengine_+0xa5c)
[force_exit_all] #12 0x7f2b904114fe (SQLengine+0x3e)
[force_exit_all] #13 0x7f2b9098f2cf (runScenario+0x6f)
[force_exit_all] #14 0x7f2b909904de (MSscheduleClient+0xb6e)
[force_exit_all] #15 0x7f2b90ac7182 (doChallenge+0x132)
[force_exit_all] #16 0x7f2b917f08a7 (thread_starter+0xc7)
[force_exit_all] #17 0x7f2b9030b609 (start_thread+0xd9)
[force_exit_all] #18 0x7f2b9022e133 (clone+0x43)
*/
