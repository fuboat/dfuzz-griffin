select  
  ref_0.xxxxxxxx as c0, 
  ref_2.student_id2 as c1
from 
  students3 as ref_0
      inner join students3 as ref_1
      on ((ref_1.xxxxxxxx ||
-- 124666328
 ref_0.xxxxxxxx) 
          and (ref_1.student_id4 &
-- 752392754
 ref_1.student_id4))
    right join students as ref_2
    on (ref_0.ttt LIKE
-- 860516127
 ref_2.student_id)
where ref_0.ttt XOR
-- 1826620483
 VALUES
-- 6555366
(
    ref_1.xxxxxxxx)