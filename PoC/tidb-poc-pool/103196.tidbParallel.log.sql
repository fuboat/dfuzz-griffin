select  
  ref_0.student_id4 as c0, 
  ref_0.ttt as c1, 
  ref_0.ttt as c2, 
  ref_0.xxxxxxxx as c3
from 
  students3 as ref_0
    right join students as ref_1
    on (ref_0.ttt is not NULL)
where JSON_QUOTE
-- 1371935247
(
    case when ref_0.xxxxxxxx <
-- 722308542
 ref_0.xxxxxxxx then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
      ) ||
-- 358984857
 ref_0.ttt