 CREATE TABLE "sys"."ways" (         "id" int NOT NULL,         "username" varchar(255),         "timestamp" timestamptz(7),         CONSTRAINT "ways_id_pkey" PRIMARY KEY ("id") )  ;
 CREATE TABLE t1 (id integer, name varchar(255), t1_id_pkey varchar(1024), primary key (id, name), foreign key(id) references ways)  ;
 drop table ways;
 INSERT INTO t1 SELECT * FROM t1  ; 
/*
[force_exit_all] #0 0x7efcc49bb2d6 (rel_insert+0x1f6)
[force_exit_all] #1 0x7efcc49c293e (rel_updates+0x3d1e)
[force_exit_all] #2 0x7efcc4994e1d (rel_semantic+0x4ed)
[force_exit_all] #3 0x7efcc4789cf3 (sql_symbol2relation+0x93)
[force_exit_all] #4 0x7efcc47b6b84 (SQLparser+0x624)
[force_exit_all] #5 0x7efcc47b5cbc (SQLengine_+0xa5c)
[force_exit_all] #6 0x7efcc47b34fe (SQLengine+0x3e)
[force_exit_all] #7 0x7efcc4d312cf (runScenario+0x6f)
[force_exit_all] #8 0x7efcc4d324de (MSscheduleClient+0xb6e)
[force_exit_all] #9 0x7efcc4e69182 (doChallenge+0x132)
[force_exit_all] #10 0x7efcc5b928a7 (thread_starter+0xc7)
[force_exit_all] #11 0x7efcc46ad609 (start_thread+0xd9)
[force_exit_all] #12 0x7efcc45d0133 (clone+0x43)
*/
