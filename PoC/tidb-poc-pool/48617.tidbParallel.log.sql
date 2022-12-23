select  
  subq_0.c11 as c0, 
  subq_0.c7 as c1
from 
  (select  
        ref_2.ttt as c0, 
        ref_1.ttt as c1, 
        ref_2.xxxxxxxx as c2, 
        ref_0.ttt as c3, 
        ref_0.student_id4 as c4, 
        ref_1.ttt as c5, 
        ref_1.xxxxxxxx as c6, 
        ref_2.ttt as c7, 
        ref_0.student_id4 as c8, 
        ref_2.student_id4 as c9, 
        ref_2.xxxxxxxx as c10, 
        ref_0.ttt as c11
      from 
        students3 as ref_0
          inner join students3 as ref_1
              inner join students3 as ref_2
              on (ref_2.student_id4 is not NULL)
            left join students3 as ref_3
            on (ref_2.xxxxxxxx |
-- 334267559
 ref_2.ttt)
          on ((1<>1))
      where (1=1)) as subq_0
where subq_0.c3 ^
-- 1278714474
 VALUES
-- 1869463570
(
    subq_0.c6)