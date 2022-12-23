select  
  subq_0.c4 as c0, 
  ref_0.student_id4 as c1, 
  subq_0.c5 as c2
from 
  students3 as ref_0
      left join (select  
            ref_2.student_id2 as c0, 
            ref_2.student_id3 as c1, 
            ref_1.student_id2 as c2, 
            ref_1.student_id2 as c3, 
            ref_2.student_id2 as c4, 
            ref_2.student_id3 as c5, 
            ref_1.student_id3 as c6, 
            ref_2.student_id2 as c7, 
            ref_1.student_id3 as c8
          from 
            students as ref_1
              left join students as ref_2
              on (ref_2.student_id3 is not NULL)
          where (select xxxxxxxx from students3)
               <
-- 1979835980
 ref_2.student_id) as subq_0
      on (subq_0.c6 AND
-- 1080203850
 ref_0.xxxxxxxx)
    inner join students as ref_3
    on (coalesce(subq_0.c6,
          subq_0.c0) >=
-- 1765664801
 coalesce(VALUES
-- 685444356
(
            ref_0.xxxxxxxx),
          ref_0.ttt))
where ((subq_0.c7 <=
-- 812544342
 ref_0.xxxxxxxx) 
    or (ref_0.xxxxxxxx AND
-- 243957748
 ref_0.xxxxxxxx)) 
  and (FROM_UNIXTIME
-- 1468522598
(
      ref_0.ttt,
      ref_0.ttt) ^
-- 1976731098
 ref_0.xxxxxxxx)