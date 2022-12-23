select  
  subq_0.c2 as c0, 
  subq_0.c7 as c1, 
  subq_0.c0 as c2, 
  subq_0.c2 as c3, 
  subq_0.c6 as c4, 
  subq_0.c1 as c5, 
  24 as c6, 
  subq_0.c7 as c7, 
  subq_0.c10 as c8
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_1.ttt as c1, 
        ref_0.student_id2 as c2, 
        ref_3.student_id2 as c3, 
        ref_1.ttt as c4, 
        ref_3.student_id2 as c5, 
        13 as c6, 
        ref_5.xxxxxxxx as c7, 
        ref_3.student_id2 as c8, 
        24 as c9, 
        ref_5.xxxxxxxx as c10
      from 
        students as ref_0
            inner join students3 as ref_1
            on (EXISTS (
                select  
                    ref_2.xxxxxxxx as c0
                  from 
                    students3 as ref_2
                  where (1<>1)))
          inner join students as ref_3
            right join students as ref_4
              right join students3 as ref_5
              on (ref_4.student_id ||
-- 1146948402
 ref_5.student_id4)
            on (((1<>1)) 
                or (ref_5.xxxxxxxx =
-- 453222190
 ref_5.ttt))
          on (ref_5.ttt *
-- 216028296
 null)
      where ref_4.student_id2 MOD
-- 355053539
 ref_5.xxxxxxxx) as subq_0
where (nullif(VALUES
-- 1238600403
(
        subq_0.c0),
      subq_0.c1) %
-- 946203277
 subq_0.c1) 
  or (subq_0.c7 >
-- 2129736077
 (select student_id from students)
      )