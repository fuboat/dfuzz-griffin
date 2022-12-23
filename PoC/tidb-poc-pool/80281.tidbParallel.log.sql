select  
  subq_0.c0 as c0, 
  coalesce(subq_0.c0,
    subq_0.c0) as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7
from 
  (select  
        ref_0.ttt as c0
      from 
        students3 as ref_0
          inner join students3 as ref_1
            right join students3 as ref_2
            on ((ref_2.ttt MOD
-- 2126925575
 (select ttt from students3)
                    ) 
                and ((1<>1)))
          on (ref_0.ttt &
-- 263810615
 ref_2.student_id4)
      where ref_2.student_id4 =
-- 1299302580
 ref_2.student_id4) as subq_0
where case when null /
-- 1585584545
 case when (select xxxxxxxx from students3)
             ||
-- 1142577956
 VALUES
-- 2133971114
(
            subq_0.c0) then 33 else 33 end
         then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     >
-- 459860081
 LAST_DAY
-- 1492352861
(
    subq_0.c0)