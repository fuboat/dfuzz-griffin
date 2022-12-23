select  
  subq_0.c1 as c0
from 
  (select  
        ref_2.student_id as c0, 
        ref_4.xxxxxxxx as c1
      from 
        students as ref_0
              inner join students as ref_1
              on ((1=1))
            inner join students as ref_2
            on ((1<>1))
          right join students as ref_3
            inner join students3 as ref_4
              right join students3 as ref_5
              on (ref_4.student_id4 >
-- 726371155
 ref_5.ttt)
            on (ref_4.student_id4 !=
-- 1365180540
 (select student_id4 from students3)
                  )
          on ((ref_5.xxxxxxxx >=
-- 1034514500
 ref_2.student_id) 
              and ((select ttt from students3)
                   &&
-- 959997301
 ref_1.student_id2))
      where (ref_4.xxxxxxxx OR
-- 1232056856
 ref_1.student_id2) 
        or (ref_5.ttt ^
-- 452456682
 89)) as subq_0
where case when ((1<>1)) 
      and (subq_0.c0 ^
-- 1452888574
 (select ttt from students3)
          ) then null else null end
     !=
-- 1957747793
 VALUES
-- 925357509
(
    subq_0.c1)