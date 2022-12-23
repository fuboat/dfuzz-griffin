select  
  DIFFERENCE
-- 525445259
(
    cast((select student_id2 from students)
       as TEXT),
    cast(subq_0.c0 as TEXT)) as c0, 
  subq_0.c2 as c1, 
  subq_0.c4 as c2
from 
  (select  
        ref_1.student_id2 as c0, 
        ref_2.student_id as c1, 
        (select student_id2 from students)
           as c2, 
        ref_1.student_id as c3, 
        ref_2.student_id as c4, 
        ref_3.student_id as c5, 
        ref_1.student_id as c6
      from 
        students as ref_0
          left join students as ref_1
              inner join students as ref_2
              on (ref_1.student_id LIKE
-- 792389733
 ref_2.student_id)
            inner join students as ref_3
            on ((97 is NULL) 
                or ((ref_1.student_id2 LIKE
-- 1891766632
 ref_2.student_id2) 
                  and (ref_2.student_id =
-- 24798203
 cast(null as DOUBLE))))
          on (ref_2.student_id LIKE
-- 1523958425
 (select student_id2 from students)
                )
      where (1=1)) as subq_0
where (((select student_id from students)
         is NULL) 
    or ((select student_id from students)
         is not NULL)) 
  or (subq_0.c3 is NULL)