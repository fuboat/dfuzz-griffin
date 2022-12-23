select  
  case when 87 /
-- 1789366143
 ref_1.student_id2 then case when ref_0.student_id3 |
-- 1344593499
 nullif(null,
          (select ttt from students3)
            ) then ref_1.student_id else ref_1.student_id end
       else case when ref_0.student_id3 |
-- 1344593499
 nullif(null,
          (select ttt from students3)
            ) then ref_1.student_id else ref_1.student_id end
       end
     as c0, 
  ref_0.student_id as c1, 
  ref_0.student_id as c2, 
  ref_1.student_id3 as c3, 
  ref_0.student_id as c4, 
  ref_1.student_id3 as c5, 
  ref_1.student_id3 as c6, 
  ref_1.student_id as c7, 
  ref_0.student_id as c8, 
  ref_0.student_id2 as c9, 
  ref_0.student_id3 as c10, 
  ref_1.student_id3 as c11
from 
  students as ref_0
    right join students as ref_1
    on (((select ttt from students3)
             /
-- 653468858
 nullif(null,
            (select xxxxxxxx from students3)
              )) 
        and ((select ttt from students3)
             &
-- 1477171087
 (select xxxxxxxx from students3)
            ))
where ref_0.student_id OR
-- 887077888
 case when ref_1.student_id2 ^
-- 1291554098
 VALUES
-- 1466177207
(
        ref_0.student_id) then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
    