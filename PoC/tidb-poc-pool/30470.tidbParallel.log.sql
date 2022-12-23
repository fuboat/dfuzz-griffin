select  
  ref_1.ttt as c0, 
  ref_0.xxxxxxxx as c1, 
  ref_0.ttt as c2
from 
  students3 as ref_0
    left join students3 as ref_1
      left join students as ref_2
      on (ref_2.student_id2 is NULL)
    on ((ref_2.student_id2 /
-- 1860212848
 ref_0.ttt) 
        or (((1<>1)) 
          and (ref_2.student_id2 is not NULL)))
where ((ref_0.student_id4 <>
-- 1896973031
 ref_0.ttt) 
    or ((select student_id2 from students)
         is NULL)) 
  and (((ref_1.xxxxxxxx MOD
-- 41651338
 ref_0.ttt) 
      and (ref_2.student_id !=
-- 346045529
 ref_2.student_id2)) 
    or ((ref_1.ttt >=
-- 1872132145
 ref_0.ttt) 
      or (VALUES
-- 1455388114
(
          ref_1.xxxxxxxx) ^
-- 1622576595
 ref_0.xxxxxxxx)))