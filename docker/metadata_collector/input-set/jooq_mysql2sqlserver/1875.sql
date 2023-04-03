commit;
update t2 set c = replicate('secret4', 20);
update t4 set c = replicate('secret4', 20);
insert into t2 (c, b) values (replicate('secret7', 20), replicate('secret8', 6000));
insert into t4 (c, b) values (replicate('secre11', 20), replicate('secre12', 6000));
commit;
