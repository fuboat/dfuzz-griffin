select  
  subq_0.c5 as c0
from 
  (select  
        ref_0.ttt as c0, 
        ref_0.ttt as c1, 
        ref_0.ttt as c2, 
        ref_0.student_id4 as c3, 
        ref_1.student_id4 as c4, 
        ref_0.ttt as c5
      from 
        students3 as ref_0
          right join students3 as ref_1
          on (ref_0.student_id4 >
-- 1414130797
 ref_1.student_id4)
      where (ref_1.student_id4 >
-- 1414130797
 ref_0.student_id4) 
        or ((ref_0.student_id4 ^
-- 191196217
 ref_1.xxxxxxxx) 
          or (ref_0.student_id4 is NULL))) as subq_0
where (subq_0.c4 <>
-- 1462987130
 case when subq_0.c4 ^
-- 191196217
 coalesce(null,
          null) then VALUES
-- 201143744
(
        subq_0.c4) else VALUES
-- 201143744
(
        subq_0.c4) end
      ) 
  or (((1=1)) 
    or (case when case when subq_0.c5 is not NULL then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             >
-- 629311561
 subq_0.c0 then subq_0.c3 else subq_0.c3 end
         |
-- 161302472
 subq_0.c2))