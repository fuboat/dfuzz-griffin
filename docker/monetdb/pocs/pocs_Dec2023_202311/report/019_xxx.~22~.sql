CREATE TABLE v0 ( v1 BIGINT NOT NULL PRIMARY KEY ) ; 
 SELECT 0 IS NOT NULL FROM v0 ORDER BY AVG ( max ( 331 ) ) OVER ( ORDER BY 634 NULLS FIRST ) NULLS LAST ; 
 SELECT * FROM v0 ORDER BY v1 ;  
/*
[force_exit_all] #0 0x7fa8aeb62ae3 (bind_col_exp+0xa3)
[force_exit_all] #1 0x7fa8aeb62500 (rel_base_projection+0x100)
[force_exit_all] #2 0x7fa8aeb5714e (_rel_projections+0x8ae)
[force_exit_all] #3 0x7fa8aeb1d725 (rel_table_projections+0x315)
[force_exit_all] #4 0x7fa8aeb1aaef (rel_select_exp+0x9ff)
[force_exit_all] #5 0x7fa8aeb11c20 (rel_subquery+0x5f0)
[force_exit_all] #6 0x7fa8aeb11ee3 (rel_selects+0x233)
[force_exit_all] #7 0x7fa8aeaf8d72 (rel_semantic+0x442)
[force_exit_all] #8 0x7fa8ae8edcf3 (sql_symbol2relation+0x93)
[force_exit_all] #9 0x7fa8ae91ab84 (SQLparser+0x624)
[force_exit_all] #10 0x7fa8ae919cbc (SQLengine_+0xa5c)
[force_exit_all] #11 0x7fa8ae9174fe (SQLengine+0x3e)
[force_exit_all] #12 0x7fa8aee952cf (runScenario+0x6f)
[force_exit_all] #13 0x7fa8aee964de (MSscheduleClient+0xb6e)
[force_exit_all] #14 0x7fa8aefcd182 (doChallenge+0x132)
[force_exit_all] #15 0x7fa8afcf68a7 (thread_starter+0xc7)
[force_exit_all] #16 0x7fa8ae811609 (start_thread+0xd9)
[force_exit_all] #17 0x7fa8ae734133 (clone+0x43)
*/
