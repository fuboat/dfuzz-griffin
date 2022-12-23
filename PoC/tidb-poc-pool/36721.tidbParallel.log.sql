select  
  subq_1.c1 as c0, 
  subq_1.c4 as c1, 
  (select student_id2 from students)
     as c2
from 
  (select  
          subq_0.c1 as c0, 
          subq_0.c8 as c1, 
          subq_0.c15 as c2, 
          subq_0.c10 as c3, 
          subq_0.c9 as c4, 
          subq_0.c2 as c5
        from 
          (select  
                ref_1.ttt as c0, 
                ref_0.student_id2 as c1, 
                ref_1.student_id4 as c2, 
                ref_1.xxxxxxxx as c3, 
                ref_1.xxxxxxxx as c4, 
                ref_1.xxxxxxxx as c5, 
                ref_1.xxxxxxxx as c6, 
                ref_0.student_id as c7, 
                ref_1.ttt as c8, 
                ref_1.ttt as c9, 
                ref_0.student_id3 as c10, 
                ref_1.ttt as c11, 
                ref_0.student_id3 as c12, 
                ref_1.student_id4 as c13, 
                ref_0.student_id3 as c14, 
                ref_0.student_id2 as c15, 
                ref_0.student_id3 as c16
              from 
                students as ref_0
                  right join students3 as ref_1
                  on (ref_0.student_id !=
-- 783368690
 ref_1.ttt)
              where ref_1.ttt !=
-- 1804289383
 ref_1.ttt) as subq_0
        where subq_0.c0 OR
-- 1369602726
 subq_0.c16) as subq_1
    left join students3 as ref_2
    on (ref_2.xxxxxxxx &&
-- 791698927
 subq_1.c1)
where VALUES
-- 925357509
(
    subq_1.c3) ||
-- 431530126
 ref_2.ttt