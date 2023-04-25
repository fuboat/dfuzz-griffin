/* get all tables */
SELECT name, type, parentname FROM (
SELECT column_name as name, data_type as type, table_name as parentname FROM information_schema.columns
UNION 
SELECT table_name as name, 'TABLE' as type, '' as parentname FROM information_schema.tables
UNION
select substr(t_name, 5, length(t_name)) as name, 'TRIGGER' as type, '' as parentname from db.dba.sys_triggers WHERE UPPER(t_sch) = UPPER('CURRENT_DATABASE')
) AS t

/* 
create table test_trunc (       id integer not null primary key,       txt varchar (30)       )     ;
create trigger test_trunc_it       instead of insert on test_trunc         referencing new as N     {       set triggers off;       insert into test_trunc (id, txt) values (N.id, left(N.txt, 30));     }     ;
 */

 /*
UNION 

SELECT index_name as name, 'INDEX' as type, null as parentname
FROM information_schema.statistics
*/
