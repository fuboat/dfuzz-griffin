select  
  coalesce((select student_id4 from students3)
      ,
    1) as c0, 
  ref_0.student_id as c1, 
  ref_0.student_id3 as c2
from 
  students as ref_0
    right join students as ref_1
    on (EXISTS (
        select  
            ref_2.ttt as c0, 
            ref_0.student_id as c1, 
            ref_1.student_id2 as c2
          from 
            students3 as ref_2
          where ((ref_2.ttt is not NULL) 
              and ((1=1))) 
            or ((1<>1))))
where PERIOD_ADD
-- 276217690
(
    SPACE
-- 345705290
(
      ref_1.student_id),
    ref_0.student_id3) LIKE
-- 136495343
 VALUES
-- 925357509
(
    ref_1.student_id3)