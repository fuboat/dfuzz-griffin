select  
  BIN_TO_UUID
-- 328751268
(
    subq_0.c4,
    JSON_LENGTH
-- 2016288904
(
      (select ttt from students3)
        )) as c0, 
  subq_0.c0 as c1, 
  64 as c2, 
  subq_1.c1 as c3, 
  subq_1.c1 as c4, 
  subq_0.c4 as c5, 
  subq_1.c0 as c6, 
  subq_0.c1 as c7
from 
  (select  
          (select student_id from students)
             as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id2 as c3, 
          (select xxxxxxxx from students3)
             as c4
        from 
          students as ref_0
        where ref_0.student_id2 <>
-- 188720100
 (select xxxxxxxx from students3)
            ) as subq_0
    right join (select  
          ref_1.student_id3 as c0, 
          ref_1.student_id2 as c1
        from 
          students as ref_1
            inner join students3 as ref_2
            on (ref_2.ttt ||
-- 1047691519
 ref_2.student_id4)
        where ref_1.student_id2 is NULL) as subq_1
    on (subq_0.c4 %
-- 960138706
 (select ttt from students3)
          )
where FORMAT_BYTES
-- 122293504
(
    subq_0.c4) >
-- 1294151230
 coalesce(null,
    VALUES
-- 2021392262
(
      subq_0.c4))