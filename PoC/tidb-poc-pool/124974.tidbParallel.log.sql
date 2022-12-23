select  
  subq_0.c1 as c0
from 
  (select  
        (select xxxxxxxx from students3)
           as c0, 
        ref_0.student_id2 as c1, 
        ref_0.student_id as c2
      from 
        students as ref_0
          left join students3 as ref_1
          on ((ref_1.student_id4 XOR
-- 1684062223
 ref_1.xxxxxxxx) 
              and (ref_0.student_id is NULL))
      where (ref_1.ttt MOD
-- 1329811733
 VALUES
-- 32027180
(
            ref_0.student_id2)) 
        or ((EXISTS (
            select  
                ref_1.ttt as c0
              from 
                students as ref_2
              where 26 ^
-- 1108878940
 ref_1.ttt)) 
          and ((1<>1)))) as subq_0
where coalesce(STRCMP
-- 154869305
(
      subq_0.c2,
      subq_0.c2),
    CONCAT
-- 374526214
(
      subq_0.c1,
      subq_0.c0)) *
-- 297569780
 nullif(subq_0.c1,
    subq_0.c1)