 CREATE MERGE TABLE t_base (dt_uom int) PARTITION BY RANGE ON (dt_uom)  ;
 CREATE TABLE subtable1 (a int)  ;
 CREATE ORDERED INDEX d ON subtable1(a)  ;
 ALTER TABLE t_base ADD TABLE subtable1 AS PARTITION FROM 3 TO 4 WITH NULL VALUES  ;
 INSERT INTO subtable1 VALUES (2)  ; 
/*
[force_exit_all] #0 0x7fe4617fcf7c (rel2bin_insert+0x31c)
[force_exit_all] #1 0x7fe4617eebe1 (subrel_bin+0xe41)
[force_exit_all] #2 0x7fe4617edc39 (output_rel_bin+0xb9)
[force_exit_all] #3 0x7fe461838f1f (backend_dumpstmt_body+0x2cf)
[force_exit_all] #4 0x7fe461838b62 (backend_dumpstmt+0x192)
[force_exit_all] #5 0x7fe4617d63ac (SQLparser+0xe4c)
[force_exit_all] #6 0x7fe4617d4cbc (SQLengine_+0xa5c)
[force_exit_all] #7 0x7fe4617d24fe (SQLengine+0x3e)
[force_exit_all] #8 0x7fe461d502cf (runScenario+0x6f)
[force_exit_all] #9 0x7fe461d514de (MSscheduleClient+0xb6e)
[force_exit_all] #10 0x7fe461e88182 (doChallenge+0x132)
[force_exit_all] #11 0x7fe462bb18a7 (thread_starter+0xc7)
[force_exit_all] #12 0x7fe4616cc609 (start_thread+0xd9)
[force_exit_all] #13 0x7fe4615ef133 (clone+0x43)
*/
