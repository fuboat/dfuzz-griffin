SELECT TRIM(newurl(1,1,NULL), newurl(1,1,NULL));
/*
[force_exit_all] #0 0x7fb1d97e0b00 (trimchars+0x230)
[force_exit_all] #1 0x7fb1d97e041f (str_strip2+0x6f)
[force_exit_all] #2 0x7fb1d99a24fc (do_batstr_batstr_str+0x176c)
[force_exit_all] #3 0x7fb1d996a0d8 (STRbatStrip2_bat+0xa8)
[force_exit_all] #4 0x7fb1d97a629f (runMALsequence+0xf0f)
[force_exit_all] #5 0x7fb1d97ab933 (DFLOWworker+0x4a3)
[force_exit_all] #6 0x7fb1da62d8a7 (thread_starter+0xc7)
[force_exit_all] #7 0x7fb1d9148609 (start_thread+0xd9)
[force_exit_all] #8 0x7fb1d906b133 (clone+0x43)
*/
