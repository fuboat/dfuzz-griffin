select  
  WEEK
-- 339959244
(
    11) as c0
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c0 as c1, 
        subq_0.c1 as c2, 
        subq_0.c1 as c3, 
        (select student_id3 from students)
           as c4, 
        subq_0.c1 as c5, 
        subq_0.c0 as c6, 
        subq_0.c0 as c7, 
        subq_0.c1 as c8, 
        subq_0.c1 as c9, 
        subq_0.c0 as c10, 
        subq_0.c1 as c11, 
        subq_0.c0 as c12
      from 
        (select  
              ref_0.student_id4 as c0, 
              ref_1.student_id as c1
            from 
              students3 as ref_0
                left join students as ref_1
                on ((ref_1.student_id3 is NULL) 
                    or ((ref_0.xxxxxxxx is NULL) 
                      or (ref_0.xxxxxxxx /
-- 1062903959
 ref_1.student_id2)))
            where ref_0.xxxxxxxx =
-- 1198035466
 49) as subq_0
      where (1=1)) as subq_1
where nullif(case when (select xxxxxxxx from students3)
           LIKE
-- 1434569908
 subq_1.c2 then (select ttt from students3)
         else (select ttt from students3)
         end
      ,
    VALUES
-- 705813570
(
      subq_1.c8)) =
-- 41780031
 subq_1.c11