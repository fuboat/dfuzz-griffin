select  
  subq_0.c1 as c0
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.xxxxxxxx as c1
        from 
          students3 as ref_0
        where ref_0.student_id4 AND
-- 596684635
 ref_0.ttt) as subq_0
    left join (select  
          ref_1.xxxxxxxx as c0, 
          ref_1.ttt as c1
        from 
          students3 as ref_1
        where (1<>1)) as subq_1
    on (subq_1.c0 XOR
-- 1809738985
 subq_1.c1)
where JSON_OBJECT
-- 816556927
(
    (select student_id4 from students3)
      ,
    VALUES
-- 1430378385
(
      subq_1.c1)) XOR
-- 1260047436
 subq_1.c0