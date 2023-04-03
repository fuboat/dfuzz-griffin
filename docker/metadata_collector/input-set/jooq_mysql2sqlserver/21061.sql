select iif((@@global.wait_timeout <> 2 or @@global.wait_timeout is null), 2, 3);
