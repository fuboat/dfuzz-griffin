select  
  ref_0.ttt as c0, 
  (select student_id3 from students)
     as c1, 
  (select student_id4 from students3)
     as c2, 
  ref_0.student_id4 as c3, 
  subq_0.c14 as c4, 
  subq_0.c11 as c5, 
  ref_0.xxxxxxxx as c6, 
  ref_0.xxxxxxxx as c7, 
  ref_0.xxxxxxxx as c8, 
  ref_0.ttt as c9, 
  ref_0.student_id4 as c10, 
  case when ref_0.ttt is NULL then subq_0.c1 else subq_0.c1 end
     as c11, 
  (select student_id3 from students)
     as c12
from 
  students3 as ref_0
    left join (select  
          ref_1.xxxxxxxx as c0, 
          (select ttt from students3)
             as c1, 
          ref_1.student_id4 as c2, 
          ref_1.xxxxxxxx as c3, 
          ref_1.xxxxxxxx as c4, 
          ref_1.ttt as c5, 
          ref_1.ttt as c6, 
          ref_1.xxxxxxxx as c7, 
          ref_1.ttt as c8, 
          ref_1.xxxxxxxx as c9, 
          ref_1.ttt as c10, 
          ref_1.student_id4 as c11, 
          (select student_id from students)
             as c12, 
          ref_1.student_id4 as c13, 
          ref_1.ttt as c14, 
          ref_1.ttt as c15
        from 
          students3 as ref_1
        where ref_1.student_id4 ||
-- 1146948402
 ref_1.student_id4) as subq_0
    on (((1<>1)) 
        or (subq_0.c8 <>
-- 1648484047
 subq_0.c8))
where subq_0.c2 XOR
-- 1015399722
 VALUES
-- 2074278023
(
    subq_0.c1)