select case when len([/root/fast_dir/usr/local/mysql/bin/perror]) > 0 then 1 when not (len([/root/fast_dir/usr/local/mysql/bin/perror]) > 0) then 0 end;
