select  
  subq_1.c2 as c0
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.student_id4 as c1, 
            ref_0.xxxxxxxx as c2, 
            ref_0.ttt as c3, 
            ref_0.xxxxxxxx as c4, 
            ref_0.student_id4 as c5
          from 
            students3 as ref_0
          where ((1<>1)) 
            and (ref_0.xxxxxxxx is NULL)) as subq_0
      inner join students3 as ref_1
          inner join (select  
                (select student_id4 from students3)
                   as c0, 
                ref_2.student_id4 as c1, 
                ref_2.xxxxxxxx as c2, 
                ref_2.ttt as c3, 
                ref_2.student_id4 as c4, 
                ref_2.xxxxxxxx as c5, 
                ref_2.student_id4 as c6
              from 
                students3 as ref_2
              where ref_2.student_id4 !=
-- 280696833
 ref_2.xxxxxxxx) as subq_1
          on ((1=1))
        right join students3 as ref_3
        on ((1<>1))
      on (ref_1.ttt <
-- 71707900
 subq_0.c5)
    left join students3 as ref_4
    on (ref_3.xxxxxxxx |
-- 1989894084
 subq_1.c3)
where (ref_4.ttt >=
-- 337137756
 VALUES
-- 1462872474
(
      subq_1.c5)) 
  or ((1<>1))