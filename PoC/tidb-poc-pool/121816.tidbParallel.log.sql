select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        ref_2.student_id as c1, 
        ref_2.student_id as c2
      from 
        students as ref_0
            left join students as ref_1
              inner join students as ref_2
              on (ref_2.student_id is not NULL)
            on ((select student_id from students)
                   !=
-- 1926700989
 null)
          inner join students3 as ref_3
          on (ref_1.student_id3 OR
-- 1883271621
 ref_3.xxxxxxxx)
      where 95 |
-- 1561610652
 ref_3.xxxxxxxx) as subq_0
where ((1<>1)) 
  or (((subq_0.c0 XOR
-- 1222118486
 case when subq_0.c0 is NULL then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ) 
      or (subq_0.c1 AND
-- 1031338553
 subq_0.c0)) 
    and ((subq_0.c2 %
-- 1367426141
 concat
-- 1354738316
(
          null,
          subq_0.c0)) 
      or (subq_0.c0 XOR
-- 1711081283
 VALUES
-- 1892284136
(
          subq_0.c0))))