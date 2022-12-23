select  
  88 as c0, 
  subq_1.c1 as c1, 
  subq_1.c1 as c2
from 
  (select  
          ref_0.student_id4 as c0, 
          (select student_id4 from students3)
             as c1, 
          ref_0.ttt as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.student_id4 as c4, 
          ref_0.xxxxxxxx as c5, 
          ref_0.student_id4 as c6, 
          ref_0.xxxxxxxx as c7, 
          ref_0.ttt as c8, 
          ref_0.ttt as c9, 
          (select student_id3 from students)
             as c10, 
          (select ttt from students3)
             as c11, 
          ref_0.ttt as c12, 
          ref_0.student_id4 as c13, 
          ref_0.xxxxxxxx as c14, 
          ref_0.xxxxxxxx as c15, 
          ref_0.student_id4 as c16, 
          ref_0.xxxxxxxx as c17
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx !=
-- 336465782
 ref_0.ttt) as subq_0
    left join (select  
          ref_2.student_id3 as c0, 
          (select student_id2 from students)
             as c1, 
          ref_2.student_id as c2
        from 
          students3 as ref_1
            right join students as ref_2
            on (ref_1.student_id4 AND
-- 1795519125
 ref_1.student_id4)
        where ref_1.ttt ^
-- 1943003493
 ref_2.student_id3) as subq_1
    on (subq_0.c7 |
-- 435889744
 case when subq_1.c2 is NULL then subq_1.c2 else subq_1.c2 end
          )
where (subq_0.c15 <=
-- 1884167637
 FORMAT
-- 1806119540
(
      VALUES
-- 588965557
(
        subq_1.c1),
      subq_0.c6)) 
  or (subq_0.c12 >=
-- 1857962504
 subq_1.c0)