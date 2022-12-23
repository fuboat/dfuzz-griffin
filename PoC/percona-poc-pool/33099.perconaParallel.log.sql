select  
  subq_1.c3 as c0, 
  subq_1.c0 as c1, 
  66 as c2, 
  subq_1.c6 as c3, 
  29 as c4
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        case when EXISTS (
            select  
                11 as c0
              from 
                students3 as ref_1
              where ref_1.ttt %
-- 691306440
 subq_0.c1) then (select student_id from students)
             else (select student_id from students)
             end
           as c2, 
        subq_0.c0 as c3, 
        subq_0.c1 as c4, 
        subq_0.c0 as c5, 
        subq_0.c0 as c6, 
        subq_0.c1 as c7, 
        subq_0.c0 as c8
      from 
        (select  
              ref_0.ttt as c0, 
              (select student_id4 from students3)
                 as c1
            from 
              students3 as ref_0
            where ref_0.xxxxxxxx AND
-- 1857276549
 ref_0.ttt) as subq_0
      where subq_0.c0 OR
-- 850375125
 subq_0.c0) as subq_1
where case when coalesce(nullif(null,
          JSON_KEYS
-- 92801079
(
            subq_1.c1)),
        (select xxxxxxxx from students3)
          ) >=
-- 1361039674
 subq_1.c8 then subq_1.c7 else subq_1.c7 end
     is NULL