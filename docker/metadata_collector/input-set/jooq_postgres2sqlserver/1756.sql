create table t (f1 name, f2 int, f3 text);
insert into t select proname, case when (len(proname) % 2) = 0 then pronargs else null end, prosrc from pg_proc;
select * from t where (f1 > 'binary_upgrade_set_n' and f1 < 'binary_upgrade_set_p') order by 1;
insert into t values (replicate('xyzzy', 12), 42, replicate('xyzzy', 4000));
select * from t where (f1 > 'binary_upgrade_set_n' and f1 < 'binary_upgrade_set_p') order by 1;
insert into t values (replicate('xyzzy', 12), 42, replicate('xyzzy', 4000));
