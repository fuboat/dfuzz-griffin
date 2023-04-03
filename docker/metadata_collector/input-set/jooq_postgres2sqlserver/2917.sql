create function double(@x int) returns int as begin  return (select (x * 2)); end;;
