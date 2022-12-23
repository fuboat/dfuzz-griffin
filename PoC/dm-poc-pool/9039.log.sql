select  
  subq_1.c2 as c0
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id2 as c1, 
        ref_0.student_id as c2, 
        ref_0.student_id as c3, 
        ref_4.student_id as c4
      from 
        students as ref_0
              right join students as ref_1
              on (ref_1.student_id2 is NULL)
            right join students as ref_2
                right join students as ref_3
                on (ref_3.student_id2 LIKE
-- 2111866225
 ref_3.student_id2)
              right join students as ref_4
              on (ref_4.student_id <=
-- 460431190
 ref_3.student_id)
            on (ref_2.student_id =
-- 815859315
 (select student_id from students)
                  )
          left join (select  
                ref_5.student_id2 as c0, 
                (select student_id2 from students)
                   as c1, 
                ref_5.student_id as c2, 
                ref_5.student_id as c3, 
                ref_5.student_id as c4, 
                ref_5.student_id2 as c5, 
                ref_5.student_id2 as c6, 
                ref_5.student_id as c7, 
                ref_5.student_id2 as c8, 
                ref_5.student_id as c9, 
                ref_5.student_id2 as c10, 
                (select student_id from students)
                   as c11, 
                ref_5.student_id as c12, 
                ref_5.student_id2 as c13
              from 
                students as ref_5
              where ref_5.student_id is NULL) as subq_0
          on ((1=1))
      where (1=1)) as subq_1
where ((((select student_id from students)
           is not NULL) 
      or ((subq_1.c3 <=
-- 460431190
 (select student_id from students)
            ) 
        or ((select student_id from students)
             is NULL))) 
    and ((1=1))) 
  or ((1<>1))