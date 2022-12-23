select  
  subq_0.c6 as c0, 
  subq_0.c6 as c1, 
  subq_0.c2 as c2, 
  subq_0.c6 as c3, 
  subq_0.c5 as c4, 
  right
-- 1745696855
(
    subq_0.c0,
    (select ttt from students3)
      ) as c5, 
  subq_0.c3 as c6, 
  subq_0.c1 as c7, 
  subq_0.c2 as c8, 
  subq_0.c1 as c9, 
  subq_0.c4 as c10
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_1.student_id2 as c1, 
        ref_1.student_id3 as c2, 
        ref_2.ttt as c3, 
        ref_2.xxxxxxxx as c4, 
        ref_2.student_id4 as c5, 
        ref_0.student_id4 as c6
      from 
        students3 as ref_0
          left join students as ref_1
            left join students3 as ref_2
            on ((1=1))
          on (ref_2.xxxxxxxx is NULL)
      where (ref_2.xxxxxxxx is NULL) 
        and (ref_1.student_id2 >=
-- 76912470
 (select ttt from students3)
            )) as subq_0
where (nullif(subq_0.c4,
      VALUES
-- 1549218751
(
        subq_0.c2)) AND
-- 373565109
 subq_0.c4) 
  or (subq_0.c6 is NULL)