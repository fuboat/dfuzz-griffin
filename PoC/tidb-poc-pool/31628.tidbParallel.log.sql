select  
  ref_3.student_id as c0, 
  subq_0.c3 as c1, 
  subq_1.c0 as c2, 
  subq_0.c3 as c3, 
  POWER
-- 1120090212
(
    subq_0.c2,
    subq_0.c2) as c4, 
  (select student_id from students)
     as c5, 
  UCASE
-- 534186872
(
    subq_0.c2) as c6, 
  subq_0.c2 as c7
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            ref_0.student_id4 as c1, 
            ref_0.ttt as c2, 
            ref_0.student_id4 as c3
          from 
            students3 as ref_0
          where (ref_0.ttt !=
-- 1957747793
 ref_0.student_id4) 
            and (ref_0.ttt ^
-- 1302539390
 ref_0.student_id4)) as subq_0
      left join (select  
            ref_2.student_id2 as c0
          from 
            students as ref_1
              right join students as ref_2
              on (null <
-- 1034949299
 ref_1.student_id3)
          where (1<>1)) as subq_1
      on (subq_1.c0 is not NULL)
    left join students as ref_3
    on (subq_0.c0 <>
-- 387451659
 subq_1.c0)
where (VALUES
-- 782630773
(
      subq_0.c2) is NULL) 
  or (subq_1.c0 OR
-- 970925433
 subq_0.c0)