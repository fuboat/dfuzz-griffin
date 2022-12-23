select  
  subq_0.c3 as c0, 
  subq_0.c2 as c1, 
  subq_0.c0 as c2, 
  subq_0.c5 as c3, 
  subq_0.c5 as c4
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_0.student_id as c1, 
        ref_4.student_id2 as c2, 
        ref_1.student_id as c3, 
        ref_0.student_id3 as c4, 
        ref_4.student_id2 as c5
      from 
        students as ref_0
            left join students as ref_1
            on ((select ttt from students3)
                   |
-- 1148917313
 (select ttt from students3)
                  )
          left join students3 as ref_2
            left join students as ref_3
                left join students as ref_4
                on (null <
-- 1308330959
 null)
              left join students as ref_5
              on (ref_4.student_id &&
-- 1945493634
 ref_4.student_id2)
            on (((1=1)) 
                or (null |
-- 557878660
 ref_2.xxxxxxxx))
          on (ref_2.xxxxxxxx ^
-- 1365468160
 (select xxxxxxxx from students3)
                )
      where ((ref_2.ttt <
-- 1362407396
 ref_2.ttt) 
          and (ref_2.xxxxxxxx OR
-- 1956246677
 ref_2.ttt)) 
        or (ref_3.student_id2 &
-- 673424768
 ref_2.xxxxxxxx)) as subq_0
where case when VALUES
-- 1677930180
(
        subq_0.c5) ||
-- 189577091
 subq_0.c1 then TIMEDIFF
-- 1466178855
(
      subq_0.c5,
      (select xxxxxxxx from students3)
        ) else TIMEDIFF
-- 1466178855
(
      subq_0.c5,
      (select xxxxxxxx from students3)
        ) end
     ||
-- 1861138496
 null