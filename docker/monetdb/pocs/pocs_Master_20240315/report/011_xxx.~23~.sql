SELECT 50 , CASE WHEN COUNT ( ) OVER ( ) THEN ( 63 ) END
/*
[force_exit_all] #0 0x7f232aa70e6c (mvc_row_result_wrap+0x7bc)
[force_exit_all] #1 0x7f232afe9dad (runMALsequence+0xe8d)
[force_exit_all] #2 0x7f232afe8ace (runMAL+0xee)
[force_exit_all] #3 0x7f232aa8f9d2 (SQLrun+0x142)
[force_exit_all] #4 0x7f232aa91499 (SQLengineIntern+0xc9)
[force_exit_all] #5 0x7f232aa8e0d2 (SQLengine_+0x1122)
[force_exit_all] #6 0x7f232aa8b1fe (SQLengine+0x3e)
[force_exit_all] #7 0x7f232b00fb2f (runScenario+0x6f)
[force_exit_all] #8 0x7f232b010cfe (MSscheduleClient+0xb6e)
[force_exit_all] #9 0x7f232b1546c2 (doChallenge+0x132)
[force_exit_all] #10 0x7f232bf71b38 (thread_starter+0x318)
[force_exit_all] #11 0x7f232a982609 (start_thread+0xd9)
[force_exit_all] #12 0x7f232a8a5353 (clone+0x43)
*/
