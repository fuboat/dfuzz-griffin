select  
  ref_1.xxxxxxxx as c0, 
  ref_2.ttt as c1, 
  ref_2.student_id4 as c2, 
  10 as c3, 
  ref_0.student_id as c4
from 
  students as ref_0
      inner join students3 as ref_1
      on (ref_1.ttt MOD
-- 700975927
 ref_1.ttt)
    left join students3 as ref_2
    on (ref_1.student_id4 = ref_2.student_id4 )
where case when ref_2.xxxxxxxx &
-- 456959710
 ref_1.ttt then nullif(ref_2.ttt,
      VALUES
-- 1894924677
(
        ref_1.xxxxxxxx)) else nullif(ref_2.ttt,
      VALUES
-- 1894924677
(
        ref_1.xxxxxxxx)) end
     ^
-- 1538545323
 ref_1.xxxxxxxx