select  
  subq_1.c1 as c0, 
  48 as c1, 
  subq_1.c4 as c2, 
  subq_0.c1 as c3, 
  subq_1.c4 as c4
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3
        from 
          students3 as ref_0
        where ref_0.student_id4 OR
-- 1497867717
 ref_0.ttt) as subq_0
    left join (select  
          ref_1.xxxxxxxx as c0, 
          ref_1.ttt as c1, 
          ref_1.xxxxxxxx as c2, 
          ref_1.ttt as c3, 
          ref_1.ttt as c4, 
          ref_1.xxxxxxxx as c5, 
          ref_1.ttt as c6, 
          ref_1.student_id4 as c7, 
          ref_1.student_id4 as c8, 
          ref_1.xxxxxxxx as c9, 
          ref_1.ttt as c10, 
          ref_1.student_id4 as c11, 
          RTRIM
-- 1241574973
(
            ref_1.xxxxxxxx) as c12, 
          ref_1.student_id4 as c13
        from 
          students3 as ref_1
        where (ref_1.ttt =
-- 980800636
 ref_1.xxxxxxxx) 
          or (ref_1.xxxxxxxx <
-- 1659934407
 ref_1.student_id4)) as subq_1
    on (subq_1.c2 |
-- 737790978
 subq_1.c6)
where (subq_1.c8 |
-- 997467670
 VALUES
-- 585745056
(
      subq_1.c11)) 
  and (subq_0.c2 XOR
-- 1889367053
 (select student_id4 from students3)
      )