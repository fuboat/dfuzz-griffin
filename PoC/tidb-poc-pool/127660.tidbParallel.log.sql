select  
  coalesce(subq_0.c0,
    (select student_id from students)
      ) as c0
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.xxxxxxxx as c1, 
            ref_0.student_id4 as c2, 
            ref_0.ttt as c3, 
            ref_0.ttt as c4
          from 
            students3 as ref_0
          where (1<>1)) as subq_0
      left join (select  
            ref_1.student_id as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id2 as c2, 
            (select xxxxxxxx from students3)
               as c3, 
            ref_1.student_id2 as c4, 
            ref_1.student_id3 as c5, 
            ref_1.student_id2 as c6, 
            ref_1.student_id as c7, 
            ref_1.student_id as c8
          from 
            students as ref_1
          where ref_1.student_id2 %
-- 1703387973
 null) as subq_1
      on (subq_0.c1 MOD
-- 291501092
 subq_0.c1)
    left join (select  
          ref_2.xxxxxxxx as c0, 
          ref_2.ttt as c1, 
          ref_2.ttt as c2, 
          ref_2.student_id4 as c3, 
          ref_2.xxxxxxxx as c4, 
          ref_2.xxxxxxxx as c5, 
          ref_2.ttt as c6
        from 
          students3 as ref_2
        where ref_2.ttt AND
-- 373565109
 ref_2.xxxxxxxx) as subq_2
    on ((subq_2.c2 MOD
-- 1420169790
 subq_1.c4) 
        and (subq_1.c4 is NULL))
where VALUES
-- 529950122
(
    subq_2.c5) OR
-- 1449277843
 subq_2.c4