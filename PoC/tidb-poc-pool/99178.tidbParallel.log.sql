select  
  ref_0.student_id as c0, 
  ref_0.student_id3 as c1, 
  coalesce(ref_2.xxxxxxxx,
    nullif(ref_2.xxxxxxxx,
      (select xxxxxxxx from students3)
        )) as c2, 
  ref_0.student_id3 as c3, 
  ref_2.ttt as c4, 
  ref_0.student_id as c5, 
  ref_0.student_id3 as c6, 
  ref_0.student_id2 as c7
from 
  students as ref_0
    left join students as ref_1
      left join students3 as ref_2
        left join students as ref_3
        on (ref_2.student_id4 = ref_3.student_id )
      on ((ref_2.ttt <>
-- 808681861
 ref_2.xxxxxxxx) 
          or (ref_2.xxxxxxxx OR
-- 1449277843
 ref_2.ttt))
    on (ref_0.student_id = ref_3.student_id )
where ((ref_2.xxxxxxxx XOR
-- 1201145489
 ref_0.student_id) 
    and ((ref_3.student_id2 /
-- 1410151948
 ref_2.ttt) 
      or (ref_2.ttt &&
-- 1464860959
 VALUES
-- 929885154
(
          ref_2.xxxxxxxx)))) 
  or (ref_2.xxxxxxxx AND
-- 169687919
 ref_2.xxxxxxxx)