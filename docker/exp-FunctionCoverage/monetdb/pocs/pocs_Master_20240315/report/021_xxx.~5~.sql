SELECT ( NULLIF ( -1 , 255 ) ) FROM GENERATE_SERIES ( 2147483647 , -1 )
/*
[force_exit_all] #0 0x7fd0f998e208 (VLTgenerator_table_+0xa48)
[force_exit_all] #1 0x7fd0f998d745 (VLTgenerator_table+0x75)
[force_exit_all] #2 0x7fd0f9fb6dad (runMALsequence+0xe8d)
[force_exit_all] #3 0x7fd0f9fbc293 (DFLOWworker+0x4a3)
[force_exit_all] #4 0x7fd0faf3eb38 (thread_starter+0x318)
[force_exit_all] #5 0x7fd0f994f609 (start_thread+0xd9)
[force_exit_all] #6 0x7fd0f9872353 (clone+0x43)
*/
