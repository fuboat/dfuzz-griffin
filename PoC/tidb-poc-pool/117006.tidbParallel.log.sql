select  
  coalesce(subq_0.c5,
    subq_0.c4) as c0, 
  subq_0.c2 as c1, 
  ref_2.student_id4 as c2, 
  subq_0.c5 as c3, 
  WEEKOFYEAR
-- 465236214
(
    subq_0.c3) as c4, 
  subq_0.c1 as c5, 
  72 as c6, 
  subq_0.c4 as c7
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.ttt as c2, 
          ref_0.ttt as c3, 
          ref_0.ttt as c4, 
          ref_0.ttt as c5
        from 
          students3 as ref_0
        where (ref_0.student_id4 &&
-- 1464860959
 ref_0.ttt) 
          and (EXISTS (
            select  
                ref_1.student_id as c0, 
                ref_0.student_id4 as c1, 
                ref_1.student_id as c2
              from 
                students as ref_1
              where (ref_1.student_id2 >=
-- 533484833
 ref_0.ttt) 
                and ((1=1))))) as subq_0
    left join students3 as ref_2
    on (((subq_0.c1 MOD
-- 1377160374
 subq_0.c0) 
          and ((1<>1))) 
        or ((subq_0.c1 MOD
-- 1081038894
 subq_0.c1) 
          or (null <>
-- 2020909913
 ref_2.student_id4)))
where VALUES
-- 929885154
(
    ref_2.xxxxxxxx) %
-- 176928911
 ref_2.student_id4