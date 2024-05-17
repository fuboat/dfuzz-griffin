CREATE TABLE v0 ( v1 oid );
 INSERT INTO v0 ( v1 ) VALUES ( 1 ) ; 
 UPDATE v0 SET v1 = ( SELECT LAST_VALUE ( ( SELECT ( v1 ) GROUP BY ( v1 ) ) ) OVER ( ORDER BY 10 RANGE v1 PRECEDING ) );
/*
[force_exit_all] #0 0x7fa0e2faf986 (GDKanalyticallast+0x1336)
[force_exit_all] #1 0x7fa0e1a2541d (do_limit_value+0x18d)
[force_exit_all] #2 0x7fa0e1a2582a (SQLlast_value+0x4a)
[force_exit_all] #3 0x7fa0e1e8f29f (runMALsequence+0xf0f)
[force_exit_all] #4 0x7fa0e1e94933 (DFLOWworker+0x4a3)
[force_exit_all] #5 0x7fa0e2d168a7 (thread_starter+0xc7)
[force_exit_all] #6 0x7fa0e1831609 (start_thread+0xd9)
[force_exit_all] #7 0x7fa0e1754133 (clone+0x43)
*/
