select  
  subq_1.c4 as c0, 
  subq_1.c5 as c1, 
  subq_1.c0 as c2, 
  coalesce(subq_1.c4,
    subq_1.c1) as c3, 
  JSON_LENGTH
-- 619675403
(
    subq_1.c2,
    null) as c4
from 
  (select  
        subq_0.c2 as c0, 
        subq_0.c2 as c1, 
        subq_0.c2 as c2, 
        subq_0.c2 as c3, 
        subq_0.c2 as c4, 
        subq_0.c2 as c5, 
        subq_0.c0 as c6
      from 
        (select  
              ref_0.ttt as c0, 
              ref_1.student_id4 as c1, 
              ref_1.student_id4 as c2, 
              ref_1.student_id4 as c3
            from 
              students3 as ref_0
                right join students3 as ref_1
                on (ref_0.student_id4 = ref_1.student_id4 )
            where ref_1.ttt is NULL) as subq_0
      where null >=
-- 737874330
 subq_0.c3) as subq_1
where subq_1.c6 XOR
-- 562823723
 case when subq_1.c1 is NULL then nullif((select xxxxxxxx from students3)
        ,
      VALUES
-- 1543216584
(
        subq_1.c0)) else nullif((select xxxxxxxx from students3)
        ,
      VALUES
-- 1543216584
(
        subq_1.c0)) end
    