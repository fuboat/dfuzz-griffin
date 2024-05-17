CREATE TABLE v0 ( v1 oid );
 INSERT INTO v0 ( v1 ) VALUES ( 992 );
 SELECT nth_value ( v1 , 1 ) OVER ( ORDER BY ( SELECT 4 WHERE 1 ) DESC ) , v1 FROM v0 ;  
/*
[force_exit_all] #0 0x7f38f195d965 (GDKanalyticalnthvalue+0x19e5)
[force_exit_all] #1 0x7f38f03d1f5d (SQLnth_value+0x71d)
[force_exit_all] #2 0x7f38f083b29f (runMALsequence+0xf0f)
[force_exit_all] #3 0x7f38f0840933 (DFLOWworker+0x4a3)
[force_exit_all] #4 0x7f38f16c28a7 (thread_starter+0xc7)
[force_exit_all] #5 0x7f38f01dd609 (start_thread+0xd9)
[force_exit_all] #6 0x7f38f0100133 (clone+0x43)
*/
