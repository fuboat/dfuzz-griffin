select  
  ref_1.student_id3 as c0, 
  ref_0.student_id as c1
from 
  students as ref_0
    left join students as ref_1
    on ((coalesce(null,
            null) <>
-- 2141416429
 null) 
        and (ref_0.student_id is not NULL))
where (((select ttt from students3)
         ^
-- 716256340
 coalesce(null,
        (select ttt from students3)
          )) 
    or ((ref_0.student_id OR
-- 1223650303
 55) 
      and ((select xxxxxxxx from students3)
           LIKE
-- 1031625998
 coalesce(null,
          (select xxxxxxxx from students3)
            )))) 
  or (ref_1.student_id3 /
-- 556202568
 case when VALUES
-- 1960985290
(
          ref_1.student_id3) <>
-- 1927473819
 null then (select ttt from students3)
         else (select ttt from students3)
         end
      )