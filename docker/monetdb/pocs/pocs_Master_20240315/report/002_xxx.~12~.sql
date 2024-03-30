SELECT ( NULLIF ( -1 , 255 ) ) FROM GENERATE_SERIES ( 2147483647 , -1 )
/*
[force_exit_all] #0 0x7f8b15f51208 (VLTgenerator_table_+0xa48)
[force_exit_all] #1 0x7f8b15f50745 (VLTgenerator_table+0x75)
[force_exit_all] #2 0x7f8b16579dad (runMALsequence+0xe8d)
[force_exit_all] #3 0x7f8b1657f293 (DFLOWworker+0x4a3)
[force_exit_all] #4 0x7f8b17501b38 (thread_starter+0x318)
[force_exit_all] #5 0x7f8b15f12609 (start_thread+0xd9)
[force_exit_all] #6 0x7f8b15e35353 (clone+0x43)
*/
