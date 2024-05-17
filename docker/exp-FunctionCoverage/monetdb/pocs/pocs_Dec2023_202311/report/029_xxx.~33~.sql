 CREATE TABLE "sys"."ways" (         "id" int NOT NULL,         "username" varchar(255),         "timestamp" timestamptz(7),         CONSTRAINT "ways_id_pkey" PRIMARY KEY ("id") )  ;
 CREATE TABLE t1 (id integer, name varchar(255), age varchar(1024), primary key (id, name), foreign key(id) references ways)  ;
 drop table ways;
 SELECT t1.id, t1.id, t1.id, round(t2.id, 80) as id     FROM t1 t1, t1 t2     WHERE t1.id = t2.id AND t1.id = t2.id     AND t1.id <> round(t2.id, 80) ; 
/*
[force_exit_all] #0 0x7f273b59175c (find_fk_index+0xac)
[force_exit_all] #1 0x7f273b590912 (find_fk+0x8e2)
[force_exit_all] #2 0x7f273b58f044 (rel_join_order_+0x7b4)
[force_exit_all] #3 0x7f273b58ea7b (rel_join_order_+0x1eb)
[force_exit_all] #4 0x7f273b5870d1 (rel_join_order+0x31)
[force_exit_all] #5 0x7f273b5502da (rel_optimizer+0x75a)
[force_exit_all] #6 0x7f273b4b3f22 (sql_processrelation+0x82)
[force_exit_all] #7 0x7f273b2bde1b (sql_symbol2relation+0x1bb)
[force_exit_all] #8 0x7f273b2eab84 (SQLparser+0x624)
[force_exit_all] #9 0x7f273b2e9cbc (SQLengine_+0xa5c)
[force_exit_all] #10 0x7f273b2e74fe (SQLengine+0x3e)
[force_exit_all] #11 0x7f273b8652cf (runScenario+0x6f)
[force_exit_all] #12 0x7f273b8664de (MSscheduleClient+0xb6e)
[force_exit_all] #13 0x7f273b99d182 (doChallenge+0x132)
[force_exit_all] #14 0x7f273c6c68a7 (thread_starter+0xc7)
[force_exit_all] #15 0x7f273b1e1609 (start_thread+0xd9)
[force_exit_all] #16 0x7f273b104133 (clone+0x43)
*/
