select  
  ref_0.ttt as c0, 
  subq_1.c2 as c1, 
  ref_0.ttt as c2
from 
  students3 as ref_0
    left join (select  
          subq_0.c2 as c0, 
          subq_0.c3 as c1, 
          subq_0.c2 as c2, 
          subq_0.c0 as c3, 
          subq_0.c5 as c4, 
          subq_0.c6 as c5
        from 
          (select  
                ref_1.student_id4 as c0, 
                ref_1.student_id4 as c1, 
                ref_1.ttt as c2, 
                (select xxxxxxxx from students3)
                   as c3, 
                ref_1.ttt as c4, 
                ref_1.xxxxxxxx as c5, 
                ref_1.xxxxxxxx as c6
              from 
                students3 as ref_1
              where ref_1.xxxxxxxx OR
-- 1894120867
 ref_1.student_id4) as subq_0
        where subq_0.c6 OR
-- 791018654
 subq_0.c5) as subq_1
    on ((1<>1))
where (ref_0.xxxxxxxx MOD
-- 1287483036
 VALUES
-- 322959500
(
      subq_1.c2)) 
  or (subq_1.c5 |
-- 227068632
 ref_0.student_id4)