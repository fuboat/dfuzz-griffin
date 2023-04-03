create table q1 (t TEXT);
create table q2 (u TEXT, v TEXT);
create table q3 (w TEXT);
select 'this does not affect things!';
delete from q3;
insert into q2 values ('x', 'y');
select * from q1;
delete from q1;
