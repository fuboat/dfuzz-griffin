select  
  subq_0.c6 as c0, 
  subq_0.c10 as c1, 
  subq_0.c9 as c2, 
  subq_0.c5 as c3
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_0.ttt as c1, 
        ref_1.student_id as c2, 
        ref_0.student_id4 as c3, 
        ref_0.student_id4 as c4, 
        case when (select student_id4 from students3)
               %
-- 655067409
 ref_1.student_id3 then ref_1.student_id2 else ref_1.student_id2 end
           as c5, 
        ref_0.xxxxxxxx as c6, 
        ref_0.student_id4 as c7, 
        ref_1.student_id3 as c8, 
        ref_1.student_id3 as c9, 
        ref_1.student_id2 as c10, 
        case when ref_0.ttt =
-- 2013175649
 ref_0.ttt then ref_0.student_id4 else ref_0.student_id4 end
           as c11, 
        ref_0.xxxxxxxx as c12, 
        ref_1.student_id2 as c13
      from 
        students3 as ref_0
          right join students as ref_1
          on (ref_0.student_id4 = ref_1.student_id )
      where (1=1)) as subq_0
where VALUES
-- 1955065241
(
    subq_0.c6) ^
-- 2060857636
 subq_0.c12