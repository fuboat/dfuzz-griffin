#!/bin/bash

grep -L "\
#3.*phc_rule_opt_semi_low\|
#3.*nsel_e2_replace\|\
#3.*rel_build_view_etab_info_recursive\|\
#3.*pha_remove_redundant_tables_adjust_npar\|\
#3.*pha_remove_redundant_tables_decrease_join_recursively\|\
#3.*dm_sys_halt_low\|#3.*rt_method_fill_arg_var_offsets\|\
#3.*mem_heap_check_magic\|\
#3.*pts_normal_tv" ./*.bt
