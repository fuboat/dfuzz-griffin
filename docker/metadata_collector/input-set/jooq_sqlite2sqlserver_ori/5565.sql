create table t1 (a int not null, b other, primary key (a));
create table t2 (a other);
create trigger t1tr on t1 for update as begin begin delete from t2; end; end;;
insert into t2 values ('active'), ('boomer'), ('atom'), ('atomic'), ('alpha channel backup abandon test aback boomer atom alpha active');
