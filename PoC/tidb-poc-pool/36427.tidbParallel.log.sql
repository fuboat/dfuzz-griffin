select  
  subq_0.c12 as c0
from 
  (select  
        7 as c0, 
        ref_1.student_id4 as c1, 
        ref_1.ttt as c2, 
        ref_2.student_id4 as c3, 
        ref_1.student_id4 as c4, 
        ref_2.student_id4 as c5, 
        (select student_id4 from students3)
           as c6, 
        ref_1.xxxxxxxx as c7, 
        ref_2.xxxxxxxx as c8, 
        ref_0.xxxxxxxx as c9, 
        ref_1.ttt as c10, 
        ref_1.student_id4 as c11, 
        ref_1.xxxxxxxx as c12, 
        ref_2.xxxxxxxx as c13, 
        ref_2.xxxxxxxx as c14, 
        (select xxxxxxxx from students3)
           as c15, 
        ref_0.xxxxxxxx as c16, 
        ref_2.student_id4 as c17, 
        ref_0.xxxxxxxx as c18, 
        ref_0.ttt as c19
      from 
        students3 as ref_0
            inner join students3 as ref_1
            on ((1<>1))
          left join students3 as ref_2
          on (ref_0.ttt is not NULL)
      where (ref_2.ttt |
-- 1894519218
 VALUES
-- 1028676782
(
            ref_0.ttt)) 
        or ((ref_2.student_id4 <
-- 2027907669
 81) 
          or (EXISTS (
            select  
                ref_2.xxxxxxxx as c0
              from 
                students3 as ref_3
              where (1=1))))) as subq_0
where mod
-- 69444267
(
    subq_0.c7,
    ROUND
-- 997191005
(
      subq_0.c2,
      null)) OR
-- 318561886
 subq_0.c14