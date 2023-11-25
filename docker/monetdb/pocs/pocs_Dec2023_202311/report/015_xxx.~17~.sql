 CREATE TABLE t1 AS SELECT     t1.value AS id,     CAST(         sys.group_concat(             CASE WHEN id.value IS NOT NULL THEN 'DB' ELSE '' END             , '')     AS BLOB) AS name FROM     sys.generate_series(0, 1000) AS t1 LEFT JOIN     sys.generate_series(0, 1000) AS id ON id.value < t1.value GROUP BY id ORDER BY id     ;
 insert into t1 (select * from t1)  ;
 insert into t1 (select * from t1)  ;
 insert into t1 (select * from t1)  ;
 insert into t1 (select * from t1)  ;
 DELETE FROM t1 WHERE id=1;  
 select nth_value(aa, 1) over (partition by bb) from analytics ;
 insert into t1 (select * from t1)  ;
 insert into t1 (select * from t1)  ; 
/*
[force_exit_all] #0 0x7ffb416f2ce7 (HEAP_malloc+0xa7)
[force_exit_all] #1 0x7ffb4170319a (BLOBput+0x7a)
[force_exit_all] #2 0x7ffb4165effe (BATappend_or_update+0x15ee)
[force_exit_all] #3 0x7ffb416656fa (BATupdate+0x4a)
[force_exit_all] #4 0x7ffb405956c1 (append_col_execute+0x8b1)
[force_exit_all] #5 0x7ffb4058197b (append_col+0xcb)
[force_exit_all] #6 0x7ffb403e02b0 (mvc_append_wrap+0x660)
[force_exit_all] #7 0x7ffb4095829f (runMALsequence+0xf0f)
[force_exit_all] #8 0x7ffb4095d933 (DFLOWworker+0x4a3)
[force_exit_all] #9 0x7ffb417df8a7 (thread_starter+0xc7)
[force_exit_all] #10 0x7ffb402fa609 (start_thread+0xd9)
[force_exit_all] #11 0x7ffb4021d133 (clone+0x43)
*/
