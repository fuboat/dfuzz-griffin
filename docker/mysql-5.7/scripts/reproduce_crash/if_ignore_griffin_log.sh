#!/bin/bash

if [ "$#" -ne 1 ]; then
    echo "You must enter exactly 1 arguments: the file name to check."
    exit 1
fi

filenameToCheck="$1"

if [ ! -f "$filenameToCheck" ]; then
    exit 1
fi

tail -100 "$filenameToCheck" | grep \
"#0.*_Z10fts_commitP5trx_t\|\
#0.*_ZNK30subselect_single_select_engine25upper_select_const_tablesEv\|\
#3.*_Z24page_dir_find_owner_slotPKh\|\
#3.*_ZL13trx_start_lowP5trx_tb\|\
#3.*_Z23dict_table_add_to_cacheP12dict_table_tmP16mem_block_info_t\|\
#4.*_Z16buf_page_get_genRK9page_id_tRK11page_size_tmP11buf_block_tmPKcmP5mtr_tb\|\
#0.*_ZN11ha_innobase26commit_inplace_alter_tableEP5TABLEP18Alter_inplace_infob\|\
#3.*pthread_attr_setschedparam\|\
#0.*_Z8closefrmP5TABLEb\|\
#0.*_ZN5mtr_t12x_lock_spaceEmPKcm\|\
#0.*list_add\|\
#0.*pthread_attr_setschedparam\|\
#4.*_Z22buf_LRU_get_free_blockP10buf_pool_t\|\
#3.*_ZL29lock_rec_convert_impl_to_explPK11buf_block_tPKhP12dict_index_tPKm\|\
#3.*_ZN19SimulatedAIOHandler2ioEv\|\
#0.*_Z15find_sys_var_exP3THDPKcmbb\|\
#0.*_ZN11json_binary12parse_binaryEPKcm+0x46" && {
    exit 1;    
}

exit 0