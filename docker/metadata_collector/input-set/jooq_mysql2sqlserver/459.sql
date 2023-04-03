create table view_role_test (id int not null, role_name varchar(50), primary key (id));
insert into view_role_test values (1, 'test_role');
select current_user;
drop table view_role_test;
