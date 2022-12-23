select distinct 
  ref_0.ttt as c0, 
  ref_1.student_id4 as c1, 
  ref_0.student_id4 as c2, 
  ref_0.ttt as c3, 
  ref_1.xxxxxxxx as c4, 
  ref_1.ttt as c5, 
  ref_1.ttt as c6, 
  ref_0.student_id4 as c7, 
  ref_0.ttt as c8, 
  case when ref_1.xxxxxxxx is not NULL then YEARWEEK
-- 107458391
(
      ref_0.xxxxxxxx,
      ref_1.student_id4) else YEARWEEK
-- 107458391
(
      ref_0.xxxxxxxx,
      ref_1.student_id4) end
     as c9, 
  ref_1.student_id4 as c10, 
  coalesce(ref_0.xxxxxxxx,
    ref_0.xxxxxxxx) as c11
from 
  students3 as ref_0
    left join students3 as ref_1
    on ((select ttt from students3)
           is not NULL)
where ref_0.ttt &
-- 527083155
 mod
-- 1582304313
(
    ref_1.student_id4,
    case when ref_0.xxxxxxxx >
-- 1949704895
 VALUES
-- 223462504
(
          ref_1.ttt) then ref_0.ttt else ref_0.ttt end
      )