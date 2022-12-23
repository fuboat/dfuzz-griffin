select  
  subq_1.c3 as c0
from 
  (select  
        subq_0.c0 as c0, 
        77 as c1, 
        subq_0.c0 as c2, 
        subq_0.c2 as c3, 
        subq_0.c1 as c4, 
        subq_0.c2 as c5, 
        subq_0.c1 as c6, 
        subq_0.c1 as c7, 
        subq_0.c0 as c8, 
        subq_0.c0 as c9, 
        subq_0.c1 as c10, 
        subq_0.c1 as c11, 
        subq_0.c2 as c12, 
        case when EXISTS (
            select  
                ref_1.student_id as c0, 
                (select xxxxxxxx from students3)
                   as c1, 
                3 as c2, 
                ref_1.student_id as c3, 
                ref_1.student_id as c4
              from 
                students as ref_1
              where ((select xxxxxxxx from students3)
                     |
-- 161302472
 subq_0.c0) 
                and (null ||
-- 1287400115
 ref_1.student_id3)) then (select student_id3 from students)
             else (select student_id3 from students)
             end
           as c13, 
        subq_0.c0 as c14, 
        subq_0.c2 as c15, 
        subq_0.c2 as c16, 
        subq_0.c0 as c17
      from 
        (select  
              (select ttt from students3)
                 as c0, 
              ref_0.student_id as c1, 
              ref_0.student_id3 as c2
            from 
              students as ref_0
            where (null OR
-- 1387533747
 (select xxxxxxxx from students3)
                  ) 
              or (((1<>1)) 
                and (ref_0.student_id3 AND
-- 878903511
 ref_0.student_id2))) as subq_0
      where subq_0.c2 =
-- 1582246977
 subq_0.c0) as subq_1
where (1=1)