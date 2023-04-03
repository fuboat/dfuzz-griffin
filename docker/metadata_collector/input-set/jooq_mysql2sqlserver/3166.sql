select iif(@slave_pos1 = @slave_pos2, [OK], ((cast(@slave_pos1 as varchar(max)) + cast([ != ] as varchar(max))) + cast(@slave_pos2 as varchar(max))));
select iif(@current_pos1 = @current_pos2, [OK], ((cast(@current_pos1 as varchar(max)) + cast([ != ] as varchar(max))) + cast(@current_pos2 as varchar(max))));
