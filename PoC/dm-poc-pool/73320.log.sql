select  
  subq_1.c0 as c0, 
  ref_2.student_id as c1
from 
  students as ref_0
      right join (select  
            ref_1.student_id2 as c0, 
            (select student_id2 from students)
               as c1, 
            ref_1.student_id as c2, 
            ref_1.student_id2 as c3
          from 
            students as ref_1
          where ref_1.student_id LIKE
-- 1967787158
 ref_1.student_id2) as subq_0
      on (subq_0.c3 is NULL)
    inner join students as ref_2
      left join (select  
            ref_3.student_id as c0
          from 
            students as ref_3
              left join students as ref_4
              on (ref_4.student_id <=
-- 1835913922
 ref_4.student_id)
          where (((select student_id2 from students)
                   is not NULL) 
              or ((select student_id2 from students)
                   is NULL)) 
            or ((select student_id from students)
                 >=
-- 2023159745
 ref_3.student_id)) as subq_1
      on (subq_1.c0 !=
-- 317457580
 subq_1.c0)
    on (ref_2.student_id2 LIKE
-- 1963140091
 ref_2.student_id)
where (1=1)