select  
  nullif(subq_1.c6,
    (select student_id4 from students3)
      ) as c0
from 
  (select  
        (select xxxxxxxx from students3)
           as c0, 
        case when EXISTS (
            select  
                ref_1.student_id4 as c0, 
                ref_1.ttt as c1, 
                ref_1.student_id4 as c2, 
                subq_0.c1 as c3, 
                ref_1.xxxxxxxx as c4, 
                subq_0.c1 as c5, 
                ref_1.ttt as c6, 
                ref_1.ttt as c7, 
                ref_1.xxxxxxxx as c8
              from 
                students3 as ref_1
              where subq_0.c1 <
-- 2141494448
 ref_1.ttt) then (select student_id3 from students)
             else (select student_id3 from students)
             end
           as c1, 
        subq_0.c1 as c2, 
        nullif(subq_0.c4,
          subq_0.c4) as c3, 
        subq_0.c3 as c4, 
        subq_0.c1 as c5, 
        subq_0.c0 as c6, 
        (select student_id3 from students)
           as c7, 
        subq_0.c0 as c8, 
        subq_0.c3 as c9
      from 
        (select  
              ref_0.student_id4 as c0, 
              (select student_id2 from students)
                 as c1, 
              ref_0.ttt as c2, 
              ref_0.ttt as c3, 
              ref_0.xxxxxxxx as c4
            from 
              students3 as ref_0
            where (ref_0.student_id4 *
-- 82646992
 ref_0.xxxxxxxx) 
              and (ref_0.student_id4 AND
-- 369897156
 ref_0.student_id4)) as subq_0
      where (select student_id from students)
           LIKE
-- 461581528
 subq_0.c1) as subq_1
where subq_1.c6 is NULL