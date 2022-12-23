select  
  BIN_TO_UUID
-- 1194548894
(
    (select student_id from students)
      ,
    nullif((select student_id from students)
        ,
      (select student_id from students)
        )) as c0, 
  subq_0.c1 as c1, 
  subq_0.c5 as c2, 
  subq_0.c5 as c3, 
  subq_0.c4 as c4, 
  subq_0.c0 as c5, 
  DATEDIFF
-- 796786335
(
    subq_0.c3,
    BENCHMARK
-- 1133480685
(
      subq_0.c5,
      subq_0.c5)) as c6, 
  subq_0.c1 as c7, 
  subq_0.c1 as c8, 
  subq_0.c5 as c9, 
  subq_0.c0 as c10
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_1.ttt as c3, 
        (select xxxxxxxx from students3)
           as c4, 
        ref_0.xxxxxxxx as c5
      from 
        students3 as ref_0
          right join students3 as ref_1
          on (ref_1.ttt <
-- 1676267480
 ref_0.ttt)
      where ref_0.xxxxxxxx is NULL) as subq_0
where ROUND
-- 383183255
(
    case when (subq_0.c2 MOD
-- 815859315
 subq_0.c2) 
        and (((1<>1)) 
          or (subq_0.c3 LIKE
-- 649826567
 (select student_id4 from students3)
              )) then VALUES
-- 456926754
(
        subq_0.c3) else VALUES
-- 456926754
(
        subq_0.c3) end
      ) <>
-- 156275812
 subq_0.c5