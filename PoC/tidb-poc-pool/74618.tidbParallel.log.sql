select  
  (select student_id4 from students3)
     as c0
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_1.student_id3 as c2, 
        ref_1.student_id as c3, 
        (select student_id from students)
           as c4, 
        ref_0.xxxxxxxx as c5, 
        ref_1.student_id2 as c6, 
        ref_0.ttt as c7, 
        ref_1.student_id3 as c8, 
        ref_1.student_id as c9, 
        ref_1.student_id as c10, 
        45 as c11, 
        ref_1.student_id3 as c12, 
        ref_0.xxxxxxxx as c13, 
        ref_1.student_id3 as c14, 
        ref_0.ttt as c15, 
        ref_1.student_id as c16, 
        ref_1.student_id2 as c17, 
        (select ttt from students3)
           as c18
      from 
        students3 as ref_0
          left join students as ref_1
          on ((ref_0.xxxxxxxx >
-- 846942590
 ref_1.student_id2) 
              and (ref_0.ttt %
-- 1125898167
 ref_0.ttt))
      where ref_0.student_id4 <
-- 1395235128
 (select ttt from students3)
          ) as subq_0
where subq_0.c3 *
-- 1631518149
 VALUES
-- 59770330
(
    subq_0.c0)