select  
  subq_0.c0 as c0, 
  subq_0.c4 as c1, 
  subq_0.c5 as c2
from 
  (select  
        (select student_id4 from students3)
           as c0, 
        ref_4.ttt as c1, 
        ref_3.student_id3 as c2, 
        ref_2.student_id as c3, 
        ref_3.student_id as c4, 
        ref_4.xxxxxxxx as c5, 
        ref_3.student_id3 as c6, 
        ref_3.student_id2 as c7, 
        ref_2.student_id as c8, 
        nullif(ref_3.student_id,
          ref_3.student_id) as c9, 
        ref_0.student_id4 as c10
      from 
        students3 as ref_0
              inner join students as ref_1
              on (ref_0.student_id4 = ref_1.student_id )
            left join students as ref_2
            on (ref_1.student_id3 = ref_2.student_id )
          right join students as ref_3
            inner join students3 as ref_4
            on (ref_4.xxxxxxxx OR
-- 1981451587
 ref_4.ttt)
          on (ref_4.student_id4 *
-- 1075762849
 (select student_id4 from students3)
                )
      where coalesce(ref_1.student_id,
          ref_4.student_id4) is NULL) as subq_0
where subq_0.c5 >
-- 762304962
 VALUES
-- 236387801
(
    subq_0.c5)