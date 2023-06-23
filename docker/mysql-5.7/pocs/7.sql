CREATE TABLE gis_multi_polygon(gis_geometrycollection INT, t1 JSON, gis_geometry varchar(15) GENERATED ALWAYS AS (concat(t1,_utf8mb4'x')) VIRTUAL);
INSERT INTO gis_multi_polygon VALUES(1, 2, default);
DROP TABLE gis_multi_polygon;
CREATE TABLE gis_multi_polygon(gis_geometrycollection INT, t1 JSON, gis_geometry varchar(15) GENERATED ALWAYS AS (concat(t1,_utf8mb4'x')) VIRTUAL);
INSERT INTO gis_multi_polygon VALUES(1, 2, default);
DROP TABLE gis_multi_polygon;
CREATE TABLE gis_multi_polygon(gis_geometrycollection INT, t1 JSON, gis_geometry varchar(15) GENERATED ALWAYS AS (concat(t1,_utf8mb4'x')) VIRTUAL);
INSERT INTO gis_multi_polygon VALUES(1, 2, default);
DROP TABLE gis_multi_polygon;
CREATE TABLE gis_multi_polygon(gis_geometrycollection INT, t1 JSON, gis_geometry varchar(15) GENERATED ALWAYS AS (concat(t1,_utf8mb4'x')) VIRTUAL);
INSERT INTO gis_multi_polygon VALUES(1, 2, default);
DROP TABLE gis_multi_polygon;
CREATE TABLE gis_multi_polygon(gis_geometrycollection INT, t1 JSON, gis_geometry varchar(15) GENERATED ALWAYS AS (concat(t1,_utf8mb4'x')) VIRTUAL);
INSERT INTO gis_multi_polygon VALUES(1, 2, default);
DROP TABLE gis_multi_polygon;
CREATE TABLE gis_multi_polygon(gis_geometrycollection INT, t1 JSON, gis_geometry varchar(15) GENERATED ALWAYS AS (concat(t1,_utf8mb4'x')) VIRTUAL);
INSERT INTO gis_multi_polygon VALUES(1, 2, default);
DROP TABLE gis_multi_polygon;
CREATE TABLE gis_multi_polygon(gis_geometrycollection INT, t1 JSON, gis_geometry varchar(15) GENERATED ALWAYS AS (concat(t1,_utf8mb4'x')) VIRTUAL);
INSERT INTO gis_multi_polygon VALUES(1, 2, default);
DROP TABLE gis_multi_polygon;

/*
[force_exit_all] #0 0x1127d46 (_ZN11json_binary12parse_binaryEPKcm+0x46)
[force_exit_all] #1 0x7f22a9 (_ZN10Field_json8val_jsonEP12Json_wrapper+0x149)
[force_exit_all] #2 0x7f2968 (_ZN10Field_json7val_strEP6StringS1_+0x108)
[force_exit_all] #3 0x108e248 (_ZN16Item_func_concat7val_strEP6String+0xc8)
[force_exit_all] #4 0x854752 (_ZN4Item19save_in_field_innerEP5Fieldb+0x292)
[force_exit_all] #5 0x83fa30 (_ZN4Item13save_in_fieldEP5Fieldb+0x30)
[force_exit_all] #6 0x13a58ed (_Z29update_generated_write_fieldsPK9st_bitmapP5TABLE+0xed)
[force_exit_all] #7 0x11eea2c (_Z11fill_recordP3THDP5TABLEPP5FieldR4ListI4ItemEP9st_bitmapSB_+0x2fc)
[force_exit_all] #8 0x11eeda8 (_Z36fill_record_n_invoke_before_triggersP3THDPP5FieldR4ListI4ItemEP5TABLE23enum_trigger_event_typei+0xc8)
[force_exit_all] #9 0x14ffd11 (_ZN14Sql_cmd_insert12mysql_insertEP3THDP10TABLE_LIST+0x1101)
[force_exit_all] #10 0x1506c3c (_ZN14Sql_cmd_insert7executeEP3THD+0x13c)
[force_exit_all] #11 0x12832f6 (_Z21mysql_execute_commandP3THDb+0x4af6)
[force_exit_all] #12 0x127d67b (_Z11mysql_parseP3THDP12Parser_state+0x70b)
[force_exit_all] #13 0x127b02c (_Z16dispatch_commandP3THDPK8COM_DATA19enum_server_command+0x1fdc)
[force_exit_all] #14 0x127c79b (_Z10do_commandP3THD+0x3eb)
[force_exit_all] #15 0x13e27c4 (handle_connection+0x2c4)
[force_exit_all] #16 0x1b77cc0 (pfs_spawn_thread+0x180)
[force_exit_all] #17 0x7ff12c477609 (start_thread+0xd9)
[force_exit_all] #18 0x7ff12bc90133 (clone+0x43)
*/