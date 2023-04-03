create table alive (status text);
insert into alive values ('committed-before-sigquit');
declare @result table (status other); insert into alive output inserted.status into @result values ('in-progress-before-sigquit'); select status from @result [r];;
select 1;
