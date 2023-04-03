create table q1 (t other);
create table q2 (u other, v other);
create table q3 (w other);
select 'this does not affect things!';
delete from q3;
insert into q2 values ('x', 'y');
select * from q1;
delete from q1;
