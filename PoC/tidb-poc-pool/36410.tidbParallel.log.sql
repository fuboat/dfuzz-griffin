select  
  ref_0.student_id as c0, 
  ref_0.student_id as c1, 
  ref_0.student_id2 as c2, 
  ref_2.ttt as c3, 
  coalesce(ref_2.xxxxxxxx,
    ref_1.xxxxxxxx) as c4
from 
  students as ref_0
      inner join students3 as ref_1
      on (((ref_1.ttt !=
-- 1038455193
 ref_1.ttt) 
            or ((ref_1.student_id4 ^
-- 1434471058
 null) 
              and ((ref_1.ttt !=
-- 1062740061
 ref_0.student_id2) 
                and (((1<>1)) 
                  and (ref_1.xxxxxxxx >=
-- 854499373
 ref_1.ttt))))) 
          and ((1<>1)))
    left join students3 as ref_2
    on (ref_0.student_id3 is NULL)
where case when ref_1.xxxxxxxx ||
-- 1120679784
 ref_1.ttt then ref_2.ttt else ref_2.ttt end
     %
-- 92295431
 VALUES
-- 980203575
(
    ref_1.ttt)