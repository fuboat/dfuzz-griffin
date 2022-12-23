select  
  subq_0.c0 as c0, 
  ref_1.ttt as c1, 
  subq_0.c0 as c2
from 
  (select  
          ref_0.xxxxxxxx as c0
        from 
          students3 as ref_0
        where ref_0.ttt is NULL) as subq_0
    left join students3 as ref_1
    on ((1=1))
where subq_0.c0 MOD
-- 1022902131
 case when subq_0.c0 >=
-- 1631421061
 ref_1.student_id4 then VALUES
-- 979880784
(
      ref_1.student_id4) else VALUES
-- 979880784
(
      ref_1.student_id4) end
    