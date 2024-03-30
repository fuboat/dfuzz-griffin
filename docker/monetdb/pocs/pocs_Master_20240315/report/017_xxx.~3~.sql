SELECT ( WITH x AS ( SELECT * FROM generate_series ( 32989 , 8100 ) EXCEPT SELECT * FROM generate_series ( 44 , 3 ) ) SELECT CASE WHEN NULL IN ( 69 , MAX ( CASE WHEN 97 THEN 66 END ) OVER ( ) + ( SELECT COUNT ( * ) ) ) THEN 41 END FROM x )
/*
[force_exit_all] #0 0x7fc9d896505c (ALGgroupby+0xec)
[force_exit_all] #1 0x7fc9d87b76e9 (runMALsequence+0x17c9)
[force_exit_all] #2 0x7fc9d87bc293 (DFLOWworker+0x4a3)
[force_exit_all] #3 0x7fc9d973eb38 (thread_starter+0x318)
[force_exit_all] #4 0x7fc9d814f609 (start_thread+0xd9)
[force_exit_all] #5 0x7fc9d8072353 (clone+0x43)
*/
