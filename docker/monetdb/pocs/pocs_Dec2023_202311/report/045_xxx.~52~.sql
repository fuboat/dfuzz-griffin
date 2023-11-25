CREATE TABLE v0 ( v1 ) as ( select * from sys . generate_series ( 0 , 10000000 , 1 ) );
 DELETE FROM v0 WHERE ( SELECT fuse ( DISTINCT NULLIF ( 10000 , v1 + 2 ) , v1 ) ) > 18446744073709551607 ;  
/*
[force_exit_all] #0 0x7ffbd74d541a (scanselect+0x3749a)
[force_exit_all] #1 0x7ffbd749709f (BATselect+0x1be9f)
[force_exit_all] #2 0x7ffbd74dca96 (BATthetaselect+0x3c6)
[force_exit_all] #3 0x7ffbd71f4290 (ALGthetaselect2+0x190)
[force_exit_all] #4 0x7ffbd704dfba (runMALsequence+0x1c2a)
[force_exit_all] #5 0x7ffbd7052933 (DFLOWworker+0x4a3)
[force_exit_all] #6 0x7ffbd7ed48a7 (thread_starter+0xc7)
[force_exit_all] #7 0x7ffbd69ef609 (start_thread+0xd9)
[force_exit_all] #8 0x7ffbd6912133 (clone+0x43)
*/
