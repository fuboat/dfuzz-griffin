select  
  case when ref_0.xxxxxxxx =
-- 1182002039
 ref_0.ttt then ref_0.student_id4 else ref_0.student_id4 end
     as c0
from 
  students3 as ref_0
    right join (select  
          ref_1.student_id as c0, 
          ref_1.student_id2 as c1, 
          ref_1.student_id as c2, 
          ref_1.student_id as c3, 
          ref_1.student_id as c4
        from 
          students as ref_1
        where (1<>1)) as subq_0
    on (ref_0.xxxxxxxx >=
-- 1209026776
 case when ref_0.ttt is not NULL then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
          )
where (ref_0.xxxxxxxx =
-- 2058375451
 JSON_KEYS
-- 1352196158
(
      ref_0.xxxxxxxx)) 
  or (VALUES
-- 833263497
(
      ref_0.xxxxxxxx) =
-- 1469269022
 ref_0.xxxxxxxx)