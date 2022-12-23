select  
  CRC32
-- 1452290963
(
    (select xxxxxxxx from students3)
      ) as c0, 
  subq_1.c0 as c1
from 
  (select  
          ref_0.student_id as c0, 
          case when (1<>1) then ref_0.student_id2 else ref_0.student_id2 end
             as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id3 as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id3 as c7, 
          ref_0.student_id3 as c8, 
          ref_0.student_id3 as c9, 
          ref_0.student_id3 as c10, 
          ref_0.student_id2 as c11
        from 
          students as ref_0
        where (null <=
-- 365903901
 (select ttt from students3)
              ) 
          and (ref_0.student_id3 is NULL)) as subq_0
    right join (select  
          ref_1.ttt as c0
        from 
          students3 as ref_1
        where ref_1.student_id4 =
-- 779978004
 ref_1.student_id4) as subq_1
    on ((select xxxxxxxx from students3)
           =
-- 1312349899
 subq_0.c2)
where (coalesce(case when (1=1) then VALUES
-- 917627997
(
          subq_1.c0) else VALUES
-- 917627997
(
          subq_1.c0) end
        ,
      nullif(null,
        tan
-- 1971428778
(
          subq_0.c10))) |
-- 1146948402
 subq_1.c0) 
  or (coalesce(subq_0.c4,
      subq_0.c3) AND
-- 389569690
 null)