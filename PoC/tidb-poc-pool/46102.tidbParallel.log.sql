select  
  subq_1.c4 as c0, 
  ref_1.student_id3 as c1
from 
  (select  
          subq_0.c1 as c0, 
          subq_0.c0 as c1, 
          subq_0.c5 as c2, 
          subq_0.c4 as c3, 
          67 as c4, 
          subq_0.c6 as c5, 
          subq_0.c1 as c6, 
          subq_0.c3 as c7, 
          subq_0.c3 as c8, 
          subq_0.c6 as c9
        from 
          (select  
                ref_0.xxxxxxxx as c0, 
                (select student_id3 from students)
                   as c1, 
                22 as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_0.xxxxxxxx as c4, 
                ref_0.ttt as c5, 
                ref_0.ttt as c6
              from 
                students3 as ref_0
              where ref_0.ttt is NULL) as subq_0
        where subq_0.c2 &
-- 17435164
 subq_0.c0) as subq_1
    right join students as ref_1
    on ((subq_1.c1 >=
-- 639464588
 subq_1.c2) 
        or (subq_1.c6 >
-- 1221005857
 subq_1.c4))
where subq_1.c5 *
-- 1240156349
 VALUES
-- 2028091955
(
    ref_1.student_id2)