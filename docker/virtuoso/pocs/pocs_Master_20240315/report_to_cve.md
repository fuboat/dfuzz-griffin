I request CVE IDs for 42 discovered vulnerabilities in Virtuoso 7.2.11. I deeply appreciate your taking on my requests.

The common information of these bugs is as follows:

[VulnerabilityType Other]
Denial of Service

------------------------------------------

[Vendor of the product]
openlink

------------------------------------------

[Affected Product Code Base]
virtuoso-opensource - 7.2.11

------------------------------------------

[Affected Component]
virtuoso server

------------------------------------------

[Attack Type Other]
denial of service

------------------------------------------

[Impact Denial of Service]
true

------------------------------------------

[Attack Vectors]
SQL statements

------------------------------------------

[Has vendor confirmed or acknowledged the vulnerability?]
true

------------------------------------------

[Discoverer]
Jingzhou Fu of Wingtecher Lab of Tsinghua University and ShuiMuYuLin Ltd

------------------------------------------



And the details of each bug are as follows (the first line is the reference to the bug, and the second line is the Suggested Description):
1.
https://github.com/openlink/virtuoso-opensource/issues/1181
An issue in the box_deserialize_string component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

2.
https://github.com/openlink/virtuoso-opensource/issues/1182
An issue in the chash_array component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

3. 
https://github.com/openlink/virtuoso-opensource/issues/1183
An issue in the sqlexp component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

4. 
https://github.com/openlink/virtuoso-opensource/issues/1184
An issue in the dc_add_int component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

5. 
https://github.com/openlink/virtuoso-opensource/issues/1185
An issue in the dc_elt_size component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

6. 
https://github.com/openlink/virtuoso-opensource/issues/1190
An issue in the dfe_body_copy component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

7. 
https://github.com/openlink/virtuoso-opensource/issues/1191
An issue in the dfe_inx_op_col_def_table component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

8. 
https://github.com/openlink/virtuoso-opensource/issues/1192
An issue in the dfe_unit_gb_dependant component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

9. 
https://github.com/openlink/virtuoso-opensource/issues/1193
An issue in the itc_hash_compare component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

10. 
https://github.com/openlink/virtuoso-opensource/issues/1194
An issue in the itc_sample_row_check component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

11. 
https://github.com/openlink/virtuoso-opensource/issues/1195
An issue in the itc_set_param_row component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

12. 
https://github.com/openlink/virtuoso-opensource/issues/1196
An issue in the jp_add component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

13. 
https://github.com/openlink/virtuoso-opensource/issues/1197
An issue in the qi_inst_state_free component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

14. 
https://github.com/openlink/virtuoso-opensource/issues/1198
An issue in the numeric_to_dv component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

15. 
https://github.com/openlink/virtuoso-opensource/issues/1199
An issue in the psiginfo component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

16. 
https://github.com/openlink/virtuoso-opensource/issues/1204
An issue in the qi_inst_state_free component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

17. 
https://github.com/openlink/virtuoso-opensource/issues/1205
An issue in the qst_vec_get_int64 component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

18. 
https://github.com/openlink/virtuoso-opensource/issues/1206
An issue in the qst_vec_set component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

19. 
https://github.com/openlink/virtuoso-opensource/issues/1207
An issue in the row_insert_cast component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

20. 
https://github.com/openlink/virtuoso-opensource/issues/1208
An issue in the qst_vec_set_copy component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

21.  
https://github.com/openlink/virtuoso-opensource/issues/1209
An issue in the sql_tree_hash_1 component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

22.  
https://github.com/openlink/virtuoso-opensource/issues/1210
An issue in the sqlc_add_distinct_node component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

23.  
https://github.com/openlink/virtuoso-opensource/issues/1211
An issue in the sqlg_group_node component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

24.  
https://github.com/openlink/virtuoso-opensource/issues/1212
An issue in the sqlg_parallel_ts_seq component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

25.  
https://github.com/openlink/virtuoso-opensource/issues/1216
An issue in the dfe_n_in_order component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

26.  
https://github.com/openlink/virtuoso-opensource/issues/1217
An issue in the sqlg_hash_source component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

27.  
https://github.com/openlink/virtuoso-opensource/issues/1218
An issue in the sqlg_place_dpipes component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

28.  
https://github.com/openlink/virtuoso-opensource/issues/1219
An issue in the sqlg_vec_upd component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

29.  
https://github.com/openlink/virtuoso-opensource/issues/1220
An issue in the sqlo_df component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

30.  
https://github.com/openlink/virtuoso-opensource/issues/1221
An issue in the sqlo_expand_jts component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

31.  
https://github.com/openlink/virtuoso-opensource/issues/1222
An issue in the sqlo_key_part_best component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

32.  
https://github.com/openlink/virtuoso-opensource/issues/1223
An issue in the sqlo_natural_join_cond component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

33.  
https://github.com/openlink/virtuoso-opensource/issues/1224
An issue in the sqlo_place_dt_set component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

34.  
https://github.com/openlink/virtuoso-opensource/issues/1225
An issue in the sqlo_strip_in_join component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

35.  
https://github.com/openlink/virtuoso-opensource/issues/1226
An issue in the sqlo_tb_col_preds component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

36.  
https://github.com/openlink/virtuoso-opensource/issues/1227
An issue in the sqlo_try_in_loop component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

37.  
https://github.com/openlink/virtuoso-opensource/issues/1228
An issue in the sqlo_untry component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

38.  
https://github.com/openlink/virtuoso-opensource/issues/1229
An issue in the sslr_qst_get component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

39.  
https://github.com/openlink/virtuoso-opensource/issues/1230
An issue in the st_compare component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

40.  
https://github.com/openlink/virtuoso-opensource/issues/1231
An issue in the stricmp component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

41.  
https://github.com/openlink/virtuoso-opensource/issues/1232
An issue in the t_set_push component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 

42.  
https://github.com/openlink/virtuoso-opensource/issues/1233
An issue in the time_t_to_dt component of openlink virtuoso-opensource v7.2.11 allows attackers to cause a Denial of Service (DoS) via crafted SQL statements. 



I deeply appreciate your taking on my requests! Thank you again for your support!