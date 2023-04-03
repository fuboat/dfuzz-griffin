insert into numbers (oid) values (null);
insert into numbers (oid) select null from numbers;
update numbers set a = oid, b = 'abcdefghijklmnopqrstuvwxyz0123456789';
commit;
delete from numbers;
rollback;
