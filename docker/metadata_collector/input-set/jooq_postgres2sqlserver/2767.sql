save transaction s1;
save transaction s2;
save transaction s3;
rollback transaction s2;
rollback transaction s1;
save transaction s4;
save transaction s5;
commit;
