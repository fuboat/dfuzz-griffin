select  
  ref_2.xxxxxxxx as c0, 
  ref_2.xxxxxxxx as c1, 
  ref_3.xxxxxxxx as c2, 
  ref_0.ttt as c3, 
  ref_2.xxxxxxxx as c4, 
  ref_3.xxxxxxxx as c5, 
  (select student_id2 from students)
     as c6
from 
  students3 as ref_0
      left join students3 as ref_1
        inner join students3 as ref_2
        on (ref_2.xxxxxxxx |
-- 1021784812
 ref_1.ttt)
      on (ref_2.ttt ||
-- 991810563
 ref_1.xxxxxxxx)
    right join students3 as ref_3
    on (((ref_1.xxxxxxxx <
-- 1272469786
 ref_0.ttt) 
          or ((select xxxxxxxx from students3)
               MOD
-- 2002495425
 ref_3.ttt)) 
        and ((1<>1)))
where case when (ref_2.ttt <=
-- 1450573622
 ref_3.ttt) 
      and ((1<>1)) then coalesce(ref_1.student_id4,
      ref_2.student_id4) else coalesce(ref_1.student_id4,
      ref_2.student_id4) end
     /
-- 1626276121
 VALUES
-- 298662559
(
    ref_0.ttt)