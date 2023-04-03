select case when (@count_byte_columns - @count_byte_signed) = 0 then 1 when not ((@count_byte_columns - @count_byte_signed) = 0) then 0 end;
select case when (@count_object_columns - @count_object_unsigned) = 0 then 1 when not ((@count_object_columns - @count_object_unsigned) = 0) then 0 end;
