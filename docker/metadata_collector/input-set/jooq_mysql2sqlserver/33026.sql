select @@session.min_examined_row_limit;
select case when @@session.min_examined_row_limit > 4294967295 then 1 when not (@@session.min_examined_row_limit > 4294967295) then 0 end;
