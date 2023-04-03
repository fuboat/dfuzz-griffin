create table t2 (x int not null, y TEXT, primary key (x));
create table t3 (a TEXT, b TEXT);
create trigger after_t2 on t2 after insert as begin begin insert into t3 values (new.x, new.y); end; end;;
insert into t2 values (5000000000, 1);
insert into t2 values (123456789012345, 0);
