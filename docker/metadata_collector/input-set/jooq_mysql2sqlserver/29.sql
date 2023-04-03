insert into t1 values (1, 'This is a first b column', 'This is a first c column');
insert into t1 values (2, 'This is a second b column', 'This is a second c column');
insert into t1 (a) values (3);
insert into t1 values (4, 'This is a third b column', 'This is a third c column');
delete from t1 where a = 2;
