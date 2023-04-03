select iif(@pre_count >= 20, [OK], (cast([Error: too few rows seen while errors injected: ] as varchar(max)) + cast(@pre_count as varchar(max))));
