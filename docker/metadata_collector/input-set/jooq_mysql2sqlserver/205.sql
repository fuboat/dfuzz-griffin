create table t2 (b int) engine InnoDB;
create trigger tr2 on t2 for insert as for each row begin  delete from t1 where t1.%%physloc%% in (select top 1 t1.%%physloc%% from t1); end;;
save transaction A;
