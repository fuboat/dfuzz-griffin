select  
  coalesce(83,
    ref_0.student_id3) as c0, 
  case when ((ref_3.ttt >=
-- 110613202
 ref_3.ttt) 
        and ((select xxxxxxxx from students3)
             ^
-- 1983614030
 subq_0.c0)) 
      or (ref_3.xxxxxxxx >
-- 2118421993
 (select ttt from students3)
          ) then ref_0.student_id else ref_0.student_id end
     as c1, 
  subq_0.c0 as c2, 
  ref_3.ttt as c3
from 
  students as ref_0
      left join (select  
              ref_1.ttt as c0
            from 
              students3 as ref_1
            where 18 is not NULL) as subq_0
        left join students3 as ref_2
        on (null <>
-- 387451659
 ref_2.student_id4)
      on ((subq_0.c0 OR
-- 1857756970
 subq_0.c0) 
          and (ref_0.student_id3 %
-- 412776091
 ref_0.student_id3))
    left join students3 as ref_3
    on ((ref_3.xxxxxxxx >=
-- 739273303
 ref_3.xxxxxxxx) 
        or (ref_0.student_id3 is not NULL))
where (ref_2.ttt =
-- 1950955939
 ref_2.xxxxxxxx) 
  and (ref_3.student_id4 &
-- 1411549676
 VALUES
-- 420544861
(
      subq_0.c0))