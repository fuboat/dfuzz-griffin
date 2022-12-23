select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  81 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8
from 
  (select  
        ref_0.ttt as c0
      from 
        students3 as ref_0
            inner join students3 as ref_1
            on (ref_1.student_id4 is not NULL)
          right join students3 as ref_2
          on (ref_2.ttt is not NULL)
      where ref_1.ttt *
-- 1074271246
 VALUES
-- 2133971114
(
          ref_2.ttt)) as subq_0
where ((1<>1)) 
  or (null XOR
-- 404765852
 PERIOD_DIFF
-- 953697147
(
      FORMAT
-- 515119502
(
        subq_0.c0,
        subq_0.c0),
      null))