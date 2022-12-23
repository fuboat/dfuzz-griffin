select  
  coalesce(ref_2.xxxxxxxx,
    ref_3.xxxxxxxx) as c0, 
  ref_3.student_id4 as c1, 
  case when ref_3.xxxxxxxx OR
-- 527281209
 ref_3.ttt then ref_2.student_id4 else ref_2.student_id4 end
     as c2
from 
  students as ref_0
      inner join students as ref_1
        inner join students3 as ref_2
        on ((ref_2.ttt !=
-- 302941604
 ref_2.ttt) 
            or ((ref_2.student_id4 XOR
-- 791018654
 ref_2.ttt) 
              or (ref_2.student_id4 |
-- 557878660
 ref_2.ttt)))
      on (ref_2.xxxxxxxx LIKE
-- 457848347
 ref_2.ttt)
    right join students3 as ref_3
    on ((ref_2.xxxxxxxx ^
-- 1426647847
 ref_1.student_id) 
        and (ref_2.xxxxxxxx is not NULL))
where (((VALUES
-- 323791664
(
          ref_2.xxxxxxxx) |
-- 1044574246
 ref_2.xxxxxxxx) 
      and (ref_3.xxxxxxxx AND
-- 82132043
 ref_0.student_id2)) 
    or ((((1<>1)) 
        and (ref_3.xxxxxxxx !=
-- 831755997
 ref_2.ttt)) 
      and (ref_0.student_id /
-- 506059129
 ref_3.xxxxxxxx))) 
  and ((((1=1)) 
      or (ref_3.ttt %
-- 2093428923
 ref_3.ttt)) 
    or (case when case when ref_1.student_id2 XOR
-- 232970514
 ref_3.xxxxxxxx then ref_0.student_id2 else ref_0.student_id2 end
             is not NULL then ref_2.ttt else ref_2.ttt end
         AND
-- 1870912643
 ref_2.ttt))