select  
  ref_3.student_id2 as c0, 
  ref_3.student_id2 as c1
from 
  (select  
            ref_0.student_id4 as c0, 
            (select student_id4 from students3)
               as c1, 
            ref_0.student_id4 as c2, 
            (select xxxxxxxx from students3)
               as c3
          from 
            students3 as ref_0
          where ref_0.student_id4 OR
-- 1015399722
 ref_0.xxxxxxxx) as subq_0
      right join students3 as ref_1
      on ((1=1))
    left join (select  
              ref_2.ttt as c0, 
              (select xxxxxxxx from students3)
                 as c1, 
              ref_2.ttt as c2, 
              ref_2.ttt as c3
            from 
              students3 as ref_2
            where ref_2.student_id4 is not NULL) as subq_1
        left join students as ref_3
        on ((subq_1.c2 &&
-- 637594307
 subq_1.c2) 
            and (subq_1.c2 <>
-- 1217290176
 ref_3.student_id2))
      inner join students as ref_4
      on (subq_1.c1 MOD
-- 1870988342
 subq_1.c1)
    on (subq_0.c2 XOR
-- 272840964
 ref_3.student_id3)
where subq_0.c3 |
-- 1674566963
 VALUES
-- 1648790868
(
    ref_1.xxxxxxxx)