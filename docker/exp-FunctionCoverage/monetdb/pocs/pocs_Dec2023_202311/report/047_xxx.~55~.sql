 SELECT levenshtein ( 'int' , '25323' ) ;  
/*
[force_exit_all] #0 0x7f009131d6cc (sql_init_subtype+0x3c)
[force_exit_all] #1 0x7f009135b55b (res_col_create+0xdb)
[force_exit_all] #2 0x7f00912271e6 (mvc_result_value+0x66)
[force_exit_all] #3 0x7f0091198850 (mvc_scalar_value_wrap+0x210)
[force_exit_all] #4 0x7f009170729f (runMALsequence+0xf0f)
[force_exit_all] #5 0x7f0091705f3e (runMAL+0xee)
[force_exit_all] #6 0x7f00911b3bf2 (SQLrun+0x142)
[force_exit_all] #7 0x7f00911b56b9 (SQLengineIntern+0xc9)
[force_exit_all] #8 0x7f00911b2399 (SQLengine_+0x1139)
[force_exit_all] #9 0x7f00911af4fe (SQLengine+0x3e)
[force_exit_all] #10 0x7f009172d2cf (runScenario+0x6f)
[force_exit_all] #11 0x7f009172e4de (MSscheduleClient+0xb6e)
[force_exit_all] #12 0x7f0091865182 (doChallenge+0x132)
[force_exit_all] #13 0x7f009258e8a7 (thread_starter+0xc7)
[force_exit_all] #14 0x7f00910a9609 (start_thread+0xd9)
[force_exit_all] #15 0x7f0090fcc133 (clone+0x43)
*/
