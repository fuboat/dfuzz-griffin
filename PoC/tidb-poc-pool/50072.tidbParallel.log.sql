select  
  ref_1.student_id4 as c0, 
  TIMEDIFF
-- 1116323015
(
    ref_1.xxxxxxxx,
    ref_0.student_id) as c1, 
  md5
-- 311859226
(
    ref_1.xxxxxxxx) as c2, 
  coalesce(ref_0.student_id2,
    ref_0.student_id) as c3, 
  ref_1.ttt as c4, 
  ref_1.ttt as c5, 
  ref_0.student_id as c6, 
  ref_1.student_id4 as c7, 
  ref_0.student_id as c8, 
  ref_0.student_id as c9, 
  case when 16 is NULL then ref_0.student_id else ref_0.student_id end
     as c10, 
  ref_0.student_id2 as c11, 
  case when ((ref_1.xxxxxxxx !=
-- 1315634022
 ref_1.xxxxxxxx) 
        and (ref_1.student_id4 /
-- 1789366143
 (select xxxxxxxx from students3)
            )) 
      or (ref_0.student_id2 &
-- 1780695788
 ref_1.ttt) then ref_0.student_id else ref_0.student_id end
     as c12, 
  FROM_UNIXTIME
-- 1189914410
(
    ref_1.xxxxxxxx,
    ref_1.student_id4) as c13, 
  ref_1.ttt as c14, 
  ref_0.student_id as c15
from 
  students as ref_0
    right join students3 as ref_1
    on ((ref_0.student_id >=
-- 1137949908
 ref_1.ttt) 
        and (ref_1.ttt %
-- 1059961393
 ref_1.ttt))
where VALUES
-- 998171884
(
    ref_1.xxxxxxxx) MOD
-- 1369602726
 ref_0.student_id3