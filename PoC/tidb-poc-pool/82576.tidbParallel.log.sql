select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  96 as c2, 
  subq_0.c1 as c3, 
  subq_1.c0 as c4, 
  subq_1.c0 as c5, 
  subq_1.c0 as c6
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.ttt as c1, 
          ref_0.student_id4 as c2
        from 
          students3 as ref_0
        where ref_0.student_id4 <
-- 2001910442
 ref_0.ttt) as subq_0
    left join (select  
          ref_1.student_id as c0
        from 
          students as ref_1
        where (null AND
-- 826804266
 ref_1.student_id2) 
          and (((select ttt from students3)
                 >=
-- 904402852
 ref_1.student_id3) 
            and ((select ttt from students3)
                 |
-- 43383731
 (select xxxxxxxx from students3)
                ))) as subq_1
    on (subq_0.c0 <=
-- 455780329
 subq_0.c0)
where ((subq_0.c1 <>
-- 518873579
 VALUES
-- 1365626302
(
        subq_1.c0)) 
    or (subq_0.c0 >=
-- 914480998
 subq_1.c0)) 
  and (subq_0.c0 AND
-- 826804266
 subq_1.c0)