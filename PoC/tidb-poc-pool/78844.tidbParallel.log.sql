select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2
from 
  (select  
        ref_8.student_id3 as c0, 
        (select student_id3 from students)
           as c1
      from 
        students as ref_0
              inner join students3 as ref_1
              on (ref_0.student_id2 is NULL)
            inner join students3 as ref_2
                inner join students as ref_3
                on (ref_3.student_id =
-- 481326312
 ref_2.xxxxxxxx)
              left join students3 as ref_4
                inner join students as ref_5
                  inner join students as ref_6
                  on ((select ttt from students3)
                         /
-- 1653567869
 ref_6.student_id3)
                on (ref_5.student_id3 &&
-- 180728634
 ref_4.xxxxxxxx)
              on (ref_6.student_id3 is NULL)
            on ((ref_2.ttt <
-- 2060563645
 ref_6.student_id) 
                or (ref_0.student_id ||
-- 1614579988
 ref_1.xxxxxxxx))
          left join students3 as ref_7
            right join students as ref_8
            on (ref_7.ttt &
-- 260391565
 ref_7.xxxxxxxx)
          on (null MOD
-- 652055793
 ref_2.ttt)
      where VALUES
-- 1061661180
(
          ref_3.student_id2) /
-- 1197882164
 ref_4.xxxxxxxx) as subq_0
where (1=1)