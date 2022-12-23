select  
  case when ref_0.student_id4 &
-- 691306440
 ref_1.student_id4 then ref_0.ttt else ref_0.ttt end
     as c0, 
  ref_1.xxxxxxxx as c1, 
  ref_1.student_id4 as c2, 
  ref_0.ttt as c3
from 
  students3 as ref_0
    right join students3 as ref_1
    on (((ref_0.ttt OR
-- 254712913
 ref_1.ttt) 
          or (ref_1.ttt &
-- 1191428862
 (select student_id from students)
              )) 
        and (((((null <=
-- 2062606633
 ref_0.xxxxxxxx) 
                or (null &
-- 1147527678
 ref_0.student_id4)) 
              or ((ref_0.ttt >=
-- 1945973061
 ref_0.ttt) 
                or ((1<>1)))) 
            and (ref_1.student_id4 is NULL)) 
          or (ref_0.ttt is NULL)))
where case when ref_0.xxxxxxxx <=
-- 1166334445
 ref_1.ttt then ref_0.ttt else ref_0.ttt end
     <=
-- 700859594
 VALUES
-- 1137666726
(
    ref_1.student_id4)