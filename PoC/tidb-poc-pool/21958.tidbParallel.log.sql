select  
  ref_1.ttt as c0, 
  ref_1.ttt as c1
from 
  students3 as ref_0
    right join students3 as ref_1
    on (ref_0.student_id4 = ref_1.student_id4 )
where ref_0.ttt <=
-- 642527007
 case when ref_0.ttt XOR
-- 225627540
 VALUES
-- 1472745083
(
        ref_0.student_id4) then ref_1.ttt else ref_1.ttt end
    