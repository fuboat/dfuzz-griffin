select  
  ref_3.student_id2 as c0, 
  ref_0.student_id4 as c1, 
  ref_0.ttt as c2, 
  ref_0.student_id4 as c3
from 
  students3 as ref_0
    right join (select  
            ref_2.student_id3 as c0, 
            ref_2.student_id3 as c1, 
            ref_2.student_id3 as c2, 
            ref_2.student_id as c3, 
            ref_1.student_id2 as c4, 
            ref_2.student_id2 as c5, 
            ref_1.student_id2 as c6
          from 
            students as ref_1
              inner join students as ref_2
              on (ref_2.student_id2 is not NULL)
          where ref_2.student_id &
-- 673424768
 (select ttt from students3)
              ) as subq_0
      right join students as ref_3
      on (subq_0.c1 = ref_3.student_id )
    on (ref_0.xxxxxxxx AND
-- 719713118
 ref_0.xxxxxxxx)
where NULLIF
-- 882142838
(
    subq_0.c6,
    nullif(VALUES
-- 1061661180
(
        ref_3.student_id),
      ref_0.ttt)) <
-- 1498664542
 subq_0.c6