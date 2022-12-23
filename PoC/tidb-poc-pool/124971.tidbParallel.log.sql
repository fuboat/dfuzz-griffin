select  
  subq_0.c18 as c0, 
  subq_0.c21 as c1, 
  subq_0.c8 as c2, 
  subq_0.c5 as c3, 
  subq_0.c9 as c4
from 
  (select  
        ref_1.ttt as c0, 
        ref_1.student_id4 as c1, 
        ref_0.student_id4 as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_2.student_id2 as c4, 
        20 as c5, 
        ref_2.student_id2 as c6, 
        (select student_id3 from students)
           as c7, 
        ref_2.student_id3 as c8, 
        ref_1.ttt as c9, 
        ref_1.student_id4 as c10, 
        ref_0.xxxxxxxx as c11, 
        ref_1.xxxxxxxx as c12, 
        ref_0.xxxxxxxx as c13, 
        ref_2.student_id as c14, 
        ref_2.student_id as c15, 
        case when (select xxxxxxxx from students3)
               >
-- 1152247220
 ref_0.ttt then ref_2.student_id else ref_2.student_id end
           as c16, 
        (select student_id2 from students)
           as c17, 
        ref_0.student_id4 as c18, 
        ref_1.ttt as c19, 
        ref_2.student_id3 as c20, 
        case when ref_0.xxxxxxxx AND
-- 193030291
 ref_1.student_id4 then ref_2.student_id3 else ref_2.student_id3 end
           as c21
      from 
        students3 as ref_0
          right join students3 as ref_1
            left join students as ref_2
            on ((ref_1.xxxxxxxx >
-- 1152247220
 ref_1.ttt) 
                or (ref_1.student_id4 &
-- 1338803123
 ref_1.ttt))
          on (ref_1.xxxxxxxx OR
-- 2041555027
 null)
      where ref_1.xxxxxxxx is not NULL) as subq_0
where (subq_0.c3 <=
-- 2119547937
 VALUES
-- 417189586
(
      subq_0.c13)) 
  or (subq_0.c13 OR
-- 2047144572
 subq_0.c19)