select  
  35 as c0
from 
  (select  
        ref_2.student_id as c0, 
        ref_1.student_id as c1, 
        ref_2.student_id3 as c2, 
        ref_1.student_id as c3
      from 
        students3 as ref_0
            right join students as ref_1
            on (ref_0.student_id4 = ref_1.student_id )
          right join students as ref_2
          on (ref_1.student_id ^
-- 41155977
 ref_0.xxxxxxxx)
      where ref_2.student_id3 <=
-- 1311867490
 VALUES
-- 1543216584
(
          ref_0.xxxxxxxx)) as subq_0
where (7 is not NULL) 
  or (((subq_0.c2 >
-- 1547586952
 null) 
      and (((select xxxxxxxx from students3)
             <=
-- 281887950
 (select xxxxxxxx from students3)
            ) 
        or (subq_0.c2 is not NULL))) 
    and (coalesce(subq_0.c1,
        subq_0.c0) is not NULL))