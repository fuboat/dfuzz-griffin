select  
  subq_1.c2 as c0, 
  subq_1.c0 as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  JSON_ARRAY
-- 1360933007
(
    COMPRESS
-- 1604665417
(
      case when subq_1.c0 is NULL then JSON_STORAGE_SIZE
-- 2138704485
(
          subq_1.c1) else JSON_STORAGE_SIZE
-- 2138704485
(
          subq_1.c1) end
        ),
    subq_1.c0) as c4
from 
  (select  
        subq_0.c0 as c0, 
        ref_0.student_id as c1, 
        ref_0.student_id3 as c2
      from 
        students as ref_0
            right join students3 as ref_1
            on (ref_1.xxxxxxxx >=
-- 1775473788
 ref_0.student_id3)
          inner join (select  
                ref_2.student_id4 as c0
              from 
                students3 as ref_2
              where (1=1)) as subq_0
          on (ref_1.xxxxxxxx ^
-- 1894519218
 ref_1.xxxxxxxx)
      where (select xxxxxxxx from students3)
           LIKE
-- 389040743
 ref_1.ttt) as subq_1
where coalesce(nullif(nullif(case when (select ttt from students3)
               <>
-- 260152959
 subq_1.c1 then VALUES
-- 761267672
(
            subq_1.c1) else VALUES
-- 761267672
(
            subq_1.c1) end
          ,
        (select xxxxxxxx from students3)
          ),
      json_valid
-- 160715005
(
        subq_1.c0)),
    IFNULL
-- 1217038602
(
      subq_1.c0,
      subq_1.c0)) %
-- 511702305
 (select ttt from students3)
    