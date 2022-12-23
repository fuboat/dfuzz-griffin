select  
  subq_0.c3 as c0, 
  subq_0.c4 as c1
from 
  (select  
        ref_3.ttt as c0, 
        ref_1.student_id3 as c1, 
        ref_1.student_id as c2, 
        91 as c3, 
        ref_1.student_id3 as c4, 
        case when (1<>1) then ref_3.student_id4 else ref_3.student_id4 end
           as c5, 
        ref_3.xxxxxxxx as c6, 
        ref_2.student_id3 as c7, 
        ref_1.student_id2 as c8, 
        ref_1.student_id as c9, 
        ref_3.student_id4 as c10
      from 
        students as ref_0
          right join students as ref_1
              right join students as ref_2
              on (ref_1.student_id = ref_2.student_id )
            inner join students3 as ref_3
            on (ref_2.student_id = ref_3.student_id4 )
          on (ref_0.student_id3 = ref_3.student_id4 )
      where nullif(ref_3.xxxxxxxx,
          ref_3.xxxxxxxx) XOR
-- 90403228
 ref_3.ttt) as subq_0
where VALUES
-- 943639044
(
    subq_0.c0) |
-- 998597238
 subq_0.c5