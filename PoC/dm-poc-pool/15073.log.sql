select  
  subq_0.c0 as c0, 
  (select student_id5 from students3)
     as c1, 
  (select student_id from students)
     as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c1 as c7, 
  61 as c8, 
  subq_0.c0 as c9, 
  DIFFERENCE
-- 2001100545
(
    cast(subq_0.c0 as VARCHAR),
    cast(subq_0.c1 as VARCHAR)) as c10, 
  70 as c11, 
  subq_0.c0 as c12, 
  case when (1=1) then subq_0.c0 else subq_0.c0 end
     as c13, 
  EXTRACT
-- 1585990364
(
    cast((select student_id4 from students3)
       as VARCHAR),
    cast(subq_0.c1 as VARCHAR)) as c14
from 
  (select  
        ref_2.student_id as c0, 
        ref_2.student_id as c1
      from 
        students3 as ref_0
          right join students as ref_1
              inner join students as ref_2
              on (ref_1.student_id = ref_2.student_id )
            inner join students3 as ref_3
            on (ref_1.student_id = ref_3.student_id4 )
          on (ref_0.student_id4 = ref_3.student_id4 )
      where ref_2.student_id <=
-- 424238335
 (select student_id from students)
          ) as subq_0
where subq_0.c0 >
-- 1189641421
 cast(null as VARCHAR)