select  
  subq_1.c0 as c0, 
  subq_1.c1 as c1
from 
  (select  
        subq_0.c2 as c0, 
        subq_0.c2 as c1
      from 
        (select  
                (select student_id3 from students)
                   as c0, 
                ref_0.xxxxxxxx as c1, 
                ref_0.student_id4 as c2, 
                ref_0.xxxxxxxx as c3
              from 
                students3 as ref_0
              where (1=1)) as subq_0
          right join students as ref_1
          on (subq_0.c0 = ref_1.student_id )
      where (ref_1.student_id2 is NULL) 
        and (subq_0.c0 is NULL)) as subq_1
where VALUES
-- 63056055
(
    subq_1.c0) !=
-- 1957747793
 subq_1.c0