select  
  subq_1.c2 as c0, 
  subq_1.c2 as c1
from 
  (select  
        case when EXISTS (
            select  
                ref_1.student_id2 as c0, 
                ref_1.student_id3 as c1, 
                ref_1.student_id as c2, 
                subq_0.c6 as c3
              from 
                students as ref_1
              where subq_0.c6 OR
-- 1788014412
 (select xxxxxxxx from students3)
                  ) then 25 else 25 end
           as c0, 
        subq_0.c5 as c1, 
        subq_0.c5 as c2
      from 
        (select  
              ref_0.student_id as c0, 
              ref_0.student_id3 as c1, 
              ref_0.student_id3 as c2, 
              (select student_id2 from students)
                 as c3, 
              ref_0.student_id as c4, 
              ref_0.student_id3 as c5, 
              (select ttt from students3)
                 as c6, 
              ref_0.student_id2 as c7
            from 
              students as ref_0
            where ref_0.student_id3 is NULL) as subq_0
      where case when (((select xxxxxxxx from students3)
                   OR
-- 1376035217
 null) 
              or (subq_0.c6 <>
-- 1850952926
 (select xxxxxxxx from students3)
                  )) 
            or (subq_0.c6 <>
-- 824272813
 subq_0.c3) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           =
-- 1896306640
 null) as subq_1
where subq_1.c2 is NULL