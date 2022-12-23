select  
  subq_0.c2 as c0, 
  subq_0.c2 as c1, 
  subq_0.c4 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  CHAR
-- 1386967843
(
    (select xxxxxxxx from students3)
      ,
    subq_0.c2) as c5, 
  subq_0.c3 as c6, 
  subq_0.c2 as c7, 
  coalesce(subq_0.c5,
    subq_0.c5) as c8
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        ref_1.student_id4 as c1, 
        8 as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_0.student_id2 as c4, 
        ref_1.ttt as c5
      from 
        students as ref_0
            right join students3 as ref_1
              left join students as ref_2
              on (ref_1.student_id4 = ref_2.student_id )
            on (ref_1.ttt !=
-- 865529339
 ref_1.ttt)
          right join students3 as ref_3
          on ((ref_1.ttt >=
-- 948534832
 null) 
              and (ref_1.ttt XOR
-- 1983971853
 ref_3.xxxxxxxx))
      where (1=1)) as subq_0
where (nullif(case when subq_0.c5 <
-- 172192384
 subq_0.c2 then subq_0.c5 else subq_0.c5 end
        ,
      null) is NULL) 
  or ((subq_0.c5 !=
-- 865529339
 VALUES
-- 507139204
(
        subq_0.c0)) 
    or ((select student_id from students)
         AND
-- 1021697246
 subq_0.c1))