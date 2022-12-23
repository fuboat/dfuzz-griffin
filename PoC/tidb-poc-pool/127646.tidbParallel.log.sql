select  
  subq_1.c0 as c0, 
  subq_0.c0 as c1, 
  subq_1.c0 as c2, 
  subq_0.c0 as c3, 
  subq_1.c0 as c4, 
  subq_1.c0 as c5, 
  subq_1.c0 as c6, 
  coalesce(subq_0.c0,
    subq_0.c0) as c7, 
  ref_1.student_id as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10
from 
  (select  
          ref_0.ttt as c0
        from 
          students3 as ref_0
        where (ref_0.xxxxxxxx |
-- 937558955
 ref_0.xxxxxxxx) 
          and (ref_0.xxxxxxxx is NULL)) as subq_0
    inner join students as ref_1
      left join (select  
            ref_2.student_id4 as c0
          from 
            students3 as ref_2
          where ref_2.student_id4 <
-- 243268139
 ref_2.ttt) as subq_1
      on ((select xxxxxxxx from students3)
             >=
-- 364319529
 null)
    on (VALUES
-- 1942739003
(
          subq_1.c0) OR
-- 873524566
 subq_0.c0)
where (ref_1.student_id3 is NULL) 
  and (ref_1.student_id MOD
-- 1061730690
 subq_0.c0)