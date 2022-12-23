select  
  subq_1.c0 as c0
from 
  (select  
        subq_0.c1 as c0
      from 
        (select  
              ref_0.student_id3 as c0, 
              ref_1.student_id2 as c1, 
              ref_0.student_id3 as c2, 
              ref_0.student_id3 as c3, 
              ref_0.student_id2 as c4, 
              ref_1.student_id3 as c5, 
              ref_0.student_id2 as c6, 
              (select student_id3 from students)
                 as c7, 
              ref_0.student_id2 as c8, 
              ref_0.student_id as c9
            from 
              students as ref_0
                left join students as ref_1
                on (ref_0.student_id2 &&
-- 1653005979
 (select ttt from students3)
                      )
            where (1=1)) as subq_0
      where EXISTS (
        select  
            ref_2.xxxxxxxx as c0, 
            ref_2.xxxxxxxx as c1, 
            subq_0.c1 as c2, 
            ref_2.xxxxxxxx as c3, 
            subq_0.c4 as c4, 
            ref_2.xxxxxxxx as c5, 
            ref_2.student_id4 as c6, 
            subq_0.c4 as c7, 
            ref_2.ttt as c8, 
            ref_2.xxxxxxxx as c9, 
            ref_2.ttt as c10, 
            ref_2.ttt as c11, 
            ref_2.ttt as c12, 
            ref_2.student_id4 as c13, 
            subq_0.c0 as c14, 
            ref_2.xxxxxxxx as c15, 
            ref_2.student_id4 as c16
          from 
            students3 as ref_2
          where subq_0.c7 <=
-- 1117830110
 null)) as subq_1
where VALUES
-- 1827506915
(
    subq_1.c0) |
-- 484763967
 subq_1.c0