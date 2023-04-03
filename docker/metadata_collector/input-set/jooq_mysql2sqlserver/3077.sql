create function hello(@str char(20)) returns char(50) as begin  return (('Hello, ' + cast(str as varchar(max))) + '!'); end;;
drop function hello;
drop function if exists bye;
drop function if exists bye;
