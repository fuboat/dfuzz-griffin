select  
  coalesce(subq_0.c0,
    nullif(DAYNAME
-- 2072569442
(
        subq_0.c0),
      (select student_id4 from students3)
        )) as c0
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_1.student_id2 as c1
      from 
        students3 as ref_0
          left join students as ref_1
            right join students as ref_2
            on ((select ttt from students3)
                   /
-- 818709112
 null)
          on (ref_1.student_id3 MOD
-- 366598963
 null)
      where ref_0.ttt XOR
-- 1933882658
 ref_0.xxxxxxxx) as subq_0
where subq_0.c1 /
-- 1168845736
 VALUES
-- 679000823
(
    subq_0.c1)