create global temporary table mytable (f1 int, f2 int, f3 int);
alter table mytable drop column f2;
revoke select on mytable from regress_priv_user3;
drop table mytable;
