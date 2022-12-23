select  
  44 as c0, 
  subq_0.c4 as c1
from 
  (select  
          31 as c0, 
          92 as c1, 
          (select student_id from students)
             as c2, 
          ref_0.student_id as c3, 
          (select student_id from students)
             as c4, 
          ref_0.student_id as c5
        from 
          students as ref_0
        where (select xxxxxxxx from students3)
             <=
-- 1962234269
 (select ttt from students3)
            ) as subq_0
    left join students3 as ref_1
    on (subq_0.c2 = ref_1.student_id4 )
where VALUES
-- 1135392656
(
    subq_0.c2) !=
-- 155560727
 ref_1.ttt