SELECT CONTAINS ( x , x , * );
/*
[force_exit_all] #0 0xf0a9e8 (stricmp+0x28)
[force_exit_all] #1 0x7a71ec (sqlp_patch_call_if_special_or_optimizable+0x55c)
[force_exit_all] #2 0xce1afb (scn3yyparse+0xc35b)
[force_exit_all] #3 0x6c18eb (sql_compile_1+0x129b)
[force_exit_all] #4 0x7d5b40 (stmt_set_query+0x340)
[force_exit_all] #5 0x7d7a32 (sf_sql_execute+0x922)
[force_exit_all] #6 0x7d8dbe (sf_sql_execute_w+0x17e)
[force_exit_all] #7 0x7e1a7d (sf_sql_execute_wrapper+0x3d)
[force_exit_all] #8 0xe2a11c (future_wrapper+0x3fc)
[force_exit_all] #9 0xe31a1e (_thread_boot+0x11e)
[force_exit_all] #10 0x7fcbdd671609 (start_thread+0xd9)
[force_exit_all] #11 0x7fcbdd441353 (clone+0x43)
*/
