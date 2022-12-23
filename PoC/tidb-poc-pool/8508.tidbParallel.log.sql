select  
  TRUNCATE
-- 1696607024
(
    nullif(subq_0.c9,
      subq_0.c8),
    subq_0.c0) as c0, 
  subq_1.c0 as c1, 
  subq_1.c1 as c2
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.student_id4 as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id2 as c4, 
          ref_1.student_id2 as c5, 
          ref_1.student_id3 as c6, 
          ref_1.student_id as c7, 
          ref_1.student_id3 as c8, 
          ref_0.student_id4 as c9
        from 
          students3 as ref_0
            left join students as ref_1
            on (ref_1.student_id3 <=
-- 1136003931
 (select ttt from students3)
                  )
        where (select student_id from students)
             is NULL) as subq_0
    right join (select  
          ref_3.xxxxxxxx as c0, 
          ref_5.ttt as c1, 
          (select ttt from students3)
             as c2, 
          ref_5.student_id4 as c3
        from 
          students as ref_2
              left join students3 as ref_3
              on (ref_3.xxxxxxxx %
-- 1818851945
 ref_3.xxxxxxxx)
            left join students3 as ref_4
              left join students3 as ref_5
              on (ref_4.xxxxxxxx is not NULL)
            on (ref_4.ttt <>
-- 955748206
 ref_3.xxxxxxxx)
        where VALUES
-- 1578815888
(
            ref_5.xxxxxxxx) *
-- 1563167413
 ref_3.xxxxxxxx) as subq_1
    on ((1=1))
where subq_1.c1 |
-- 28358419
 subq_1.c2