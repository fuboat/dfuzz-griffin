select  
  subq_1.c0 as c0, 
  ref_2.student_id3 as c1
from 
  (select  
          ref_0.ttt as c0, 
          60 as c1
        from 
          students3 as ref_0
        where (1=1)) as subq_0
    inner join (select  
            ref_1.student_id as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id2 as c2, 
            ref_1.student_id3 as c3, 
            ref_1.student_id2 as c4
          from 
            students as ref_1
          where ref_1.student_id *
-- 168002245
 ref_1.student_id2) as subq_1
      left join students as ref_2
      on (ref_2.student_id is not NULL)
    on (POWER
-- 680326130
(
          null,
          null) &&
-- 1610120709
 subq_0.c0)
where VALUES
-- 2086888837
(
    subq_0.c0) >
-- 1682085273
 subq_0.c0