create table lock_table (a int);
grant select on lock_table to regress_locktable_user;
rollback;
commit;
rollback;
