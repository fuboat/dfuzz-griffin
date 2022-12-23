select  
  subq_1.c2 as c0, 
  subq_1.c0 as c1, 
  subq_0.c6 as c2, 
  subq_1.c2 as c3, 
  subq_0.c7 as c4, 
  subq_1.c2 as c5
from 
  (select  
          (select xxxxxxxx from students3)
             as c0, 
          ref_0.student_id4 as c1, 
          ref_0.student_id4 as c2, 
          ref_0.ttt as c3, 
          ref_0.student_id4 as c4, 
          ref_0.xxxxxxxx as c5, 
          ref_0.student_id4 as c6, 
          ref_0.student_id4 as c7, 
          ref_0.ttt as c8, 
          ref_0.ttt as c9
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx <
-- 889023311
 ref_0.xxxxxxxx) as subq_0
    inner join (select  
          ref_2.student_id2 as c0, 
          ref_1.student_id3 as c1, 
          ref_2.student_id3 as c2
        from 
          students as ref_1
            right join students as ref_2
            on (ref_2.student_id3 is NULL)
        where (1=1)) as subq_1
    on (subq_0.c8 OR
-- 1243439214
 VALUES
-- 146266066
(
          subq_0.c3))
where coalesce(subq_0.c7,
    subq_0.c4) OR
-- 1369356620
 subq_0.c1