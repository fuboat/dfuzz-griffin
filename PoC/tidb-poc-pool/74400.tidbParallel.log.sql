select  
  ref_0.student_id4 as c0, 
  ref_0.student_id4 as c1, 
  ref_1.student_id4 as c2
from 
  students3 as ref_0
    left join students3 as ref_1
    on ((ref_1.student_id4 >=
-- 1193023162
 ref_0.student_id4) 
        or (ref_1.ttt &&
-- 1049280148
 ref_1.student_id4))
where ((1<>1)) 
  or (((VALUES
-- 1736680520
(
          ref_0.student_id4) &&
-- 518774697
 ref_0.xxxxxxxx) 
      or (ref_1.ttt MOD
-- 577647724
 ref_1.ttt)) 
    or (ref_0.student_id4 is NULL))