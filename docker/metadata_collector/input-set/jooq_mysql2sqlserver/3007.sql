grant update on mysql.user to r3;
create function mysql.test_func(@s char(20)) returns char(50) as begin  return ('Test string: ' + cast(s as varchar(max))); end;;
drop function mysql.test_func;
