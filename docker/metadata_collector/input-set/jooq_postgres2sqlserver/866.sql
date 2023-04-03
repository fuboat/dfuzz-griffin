save transaction s1;
save transaction s2;
save transaction s3;
begin if 1 = 0 select 1; end;;
rollback transaction s1;
commit;
