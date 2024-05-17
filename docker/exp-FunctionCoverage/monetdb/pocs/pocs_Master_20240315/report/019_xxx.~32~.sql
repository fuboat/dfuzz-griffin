SELECT 0.100000 FROM dependencies ORDER BY max ( 'y' ) OVER ( ROWS BETWEEN 1.100000 PRECEDING AND 8 PRECEDING )
/*
[force_exit_all] #0 0x7f42471f6ed9 (strCmp+0xd9)
[force_exit_all] #1 0x7f42475b3431 (GDKanalyticalmax+0xeae1)
[force_exit_all] #2 0x7f4245edf065 (SQLmax+0x245)
[force_exit_all] #3 0x7f424634bdad (runMALsequence+0xe8d)
[force_exit_all] #4 0x7f4246351293 (DFLOWworker+0x4a3)
[force_exit_all] #5 0x7f42472d3b38 (thread_starter+0x318)
[force_exit_all] #6 0x7f4245ce4609 (start_thread+0xd9)
[force_exit_all] #7 0x7f4245c07353 (clone+0x43)
*/
