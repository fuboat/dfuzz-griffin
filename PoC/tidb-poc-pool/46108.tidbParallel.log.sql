select  
  subq_0.c0 as c0, 
  coalesce(subq_0.c0,
    subq_0.c0) as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4
from 
  (select  
        ref_3.ttt as c0
      from 
        students as ref_0
              inner join students3 as ref_1
              on (ref_1.xxxxxxxx <
-- 654887343
 ref_0.student_id2)
            right join students3 as ref_2
              inner join students3 as ref_3
              on (ref_3.xxxxxxxx AND
-- 655858699
 ref_3.ttt)
            on (ref_2.student_id4 is not NULL)
          inner join students3 as ref_4
          on ((ref_3.ttt is not NULL) 
              or ((1<>1)))
      where ref_1.ttt <=
-- 1346811305
 VALUES
-- 1675439379
(
          ref_1.ttt)) as subq_0
where (select student_id from students)
     <=
-- 1884167637
 case when null >
-- 648031326
 coalesce((select xxxxxxxx from students3)
          ,
        (select xxxxxxxx from students3)
          ) then coalesce(nullif(case when (1<>1) then (select student_id4 from students3)
             else (select student_id4 from students3)
             end
          ,
        (select student_id from students)
          ),
      TIME_TO_SEC
-- 7047983
(
        subq_0.c0)) else coalesce(nullif(case when (1<>1) then (select student_id4 from students3)
             else (select student_id4 from students3)
             end
          ,
        (select student_id from students)
          ),
      TIME_TO_SEC
-- 7047983
(
        subq_0.c0)) end
    