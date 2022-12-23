select  
  subq_1.c0 as c0, 
  76 as c1, 
  subq_1.c0 as c2, 
  subq_1.c2 as c3, 
  (select student_id from students)
     as c4, 
  case when (((null AND
-- 861543921
 subq_1.c2) 
          or (subq_1.c0 AND
-- 1448703729
 (select xxxxxxxx from students3)
              )) 
        and (subq_1.c2 is not NULL)) 
      or (null =
-- 382697713
 case when (subq_1.c1 >=
-- 1017679567
 subq_1.c1) 
            and (subq_1.c0 is NULL) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) then subq_1.c2 else subq_1.c2 end
     as c5, 
  subq_1.c0 as c6, 
  subq_1.c1 as c7, 
  35 as c8, 
  subq_1.c0 as c9, 
  subq_1.c2 as c10, 
  subq_1.c2 as c11, 
  coalesce(subq_1.c2,
    subq_1.c2) as c12, 
  subq_1.c1 as c13
from 
  (select  
        49 as c0, 
        ref_1.ttt as c1, 
        subq_0.c0 as c2
      from 
        (select  
                ref_0.ttt as c0
              from 
                students3 as ref_0
              where ref_0.student_id4 is not NULL) as subq_0
          left join students3 as ref_1
          on ((1=1))
      where ref_1.student_id4 <>
-- 1704365084
 VALUES
-- 1791559189
(
          ref_1.student_id4)) as subq_1
where subq_1.c1 AND
-- 364319529
 subq_1.c1