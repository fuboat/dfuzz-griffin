select  
  ref_1.student_id as c0, 
  ref_0.xxxxxxxx as c1, 
  ref_1.student_id2 as c2, 
  ref_0.ttt as c3, 
  ref_1.student_id as c4, 
  ref_1.student_id2 as c5, 
  ref_0.student_id4 as c6, 
  ref_0.xxxxxxxx as c7
from 
  students3 as ref_0
    right join students as ref_1
    on (ref_1.student_id |
-- 262692685
 ref_0.xxxxxxxx)
where ref_1.student_id3 ^
-- 235745791
 JSON_QUOTE
-- 1991241042
(
    case when ref_0.student_id4 ||
-- 1617876982
 ref_0.xxxxxxxx then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
      )