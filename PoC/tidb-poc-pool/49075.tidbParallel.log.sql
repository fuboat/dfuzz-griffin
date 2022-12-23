select  
  ref_1.student_id4 as c0, 
  ref_1.ttt as c1, 
  CONCAT_WS
-- 869421294
(
    null,
    ref_1.student_id4) as c2, 
  (select student_id from students)
     as c3, 
  ref_0.student_id2 as c4, 
  ref_0.student_id2 as c5, 
  ref_1.ttt as c6, 
  TIME_FORMAT
-- 1932138380
(
    ref_1.xxxxxxxx,
    ref_1.ttt) as c7, 
  POWER
-- 1204127369
(
    ref_1.student_id4,
    ref_1.xxxxxxxx) as c8, 
  ref_1.xxxxxxxx as c9
from 
  students as ref_0
    left join students3 as ref_1
    on ((ref_1.student_id4 *
-- 562824495
 null) 
        or ((1=1)))
where VALUES
-- 1897061151
(
    ref_0.student_id3) ^
-- 2142068427
 ref_1.ttt