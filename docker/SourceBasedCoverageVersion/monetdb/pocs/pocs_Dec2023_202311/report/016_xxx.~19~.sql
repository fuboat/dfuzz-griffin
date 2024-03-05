SELECT 0 , 827 ORDER BY debug ;  
/*
[force_exit_all] #0 0x7f4137cae359 (atom_get_int+0x29)
[force_exit_all] #1 0x7f4137d0130d (rel_order_by+0x51d)
[force_exit_all] #2 0x7f4137d0599b (rel_select_exp+0x18ab)
[force_exit_all] #3 0x7f4137cfbbae (rel_subquery+0x57e)
[force_exit_all] #4 0x7f4137cfbee3 (rel_selects+0x233)
[force_exit_all] #5 0x7f4137ce2d72 (rel_semantic+0x442)
[force_exit_all] #6 0x7f4137ad7cf3 (sql_symbol2relation+0x93)
[force_exit_all] #7 0x7f4137b04b84 (SQLparser+0x624)
[force_exit_all] #8 0x7f4137b03cbc (SQLengine_+0xa5c)
[force_exit_all] #9 0x7f4137b014fe (SQLengine+0x3e)
[force_exit_all] #10 0x7f413807f2cf (runScenario+0x6f)
[force_exit_all] #11 0x7f41380804de (MSscheduleClient+0xb6e)
[force_exit_all] #12 0x7f41381b7182 (doChallenge+0x132)
[force_exit_all] #13 0x7f4138ee08a7 (thread_starter+0xc7)
[force_exit_all] #14 0x7f41379fb609 (start_thread+0xd9)
[force_exit_all] #15 0x7f413791e133 (clone+0x43)
*/
