create table t1 (a other, b other, c other);
create table log (a int not null, b other, c other, primary key (a));
create trigger tr1 on t1 after insert as begin begin merge into logx using (select new.a, new.b, new.c) [t] ([a], [b], [c]) on a = [t].[a] when matched then update set c = [t].[c], b = new.b when not matched then insert (a, b, c) values ([t].[a], [t].[b], [t].[c]); end; end;;
