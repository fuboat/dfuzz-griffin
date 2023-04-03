insert into counter values (0, 0);
create trigger tr1 on t1 after insert as begin begin update counter set i = (i + 1); end; end;;
create trigger tr2 on t1 after update as begin begin update counter set u = (u + 1); end; end;;
select * from counter;
select * from counter;
select * from counter;
select a from t1;
commit;
