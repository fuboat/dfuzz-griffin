select  
  ref_0.student_id3 as c0, 
  subq_0.c3 as c1, 
  subq_0.c5 as c2
from 
  students as ref_0
    left join (select  
          ref_2.student_id as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id3 as c2, 
          ref_1.ttt as c3, 
          ref_2.student_id2 as c4, 
          (select student_id4 from students3)
             as c5, 
          ref_1.student_id4 as c6, 
          ref_1.ttt as c7
        from 
          students3 as ref_1
            inner join students as ref_2
            on (ref_1.xxxxxxxx >=
-- 484238046
 ref_1.student_id4)
        where ref_1.ttt ||
-- 431530126
 ref_1.xxxxxxxx) as subq_0
    on (ref_0.student_id3 is NULL)
where VALUES
-- 103827878
(
    subq_0.c0) LIKE
-- 1887658390
 subq_0.c1