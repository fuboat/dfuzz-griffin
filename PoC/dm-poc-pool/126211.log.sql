select  
  ref_0.student_id2 as c0
from 
  students as ref_0
where (EXISTS (
    select  
        (select student_id from students)
           as c0, 
        ref_1.student_id2 as c1
      from 
        students as ref_1
          left join students as ref_2
          on (ref_1.student_id >=
-- 889728184
 ref_2.student_id)
      where ((ref_2.student_id ==
-- 1888325480
 ref_2.student_id) 
          or ((select student_id from students)
               is not NULL)) 
        or ((select student_id from students)
             is NULL))) 
  or (((ref_0.student_id <
-- 248020139
 ref_0.student_id) 
      and ((ref_0.student_id <=
-- 654443493
 ref_0.student_id) 
        or ((EXISTS (
            select  
                ref_0.student_id as c0, 
                ref_0.student_id2 as c1
              from 
                students as ref_3
              where (1<>1))) 
          and (ref_0.student_id2 is not NULL)))) 
    and (ref_0.student_id ==
-- 1888325480
 case when ref_0.student_id >=
-- 889728184
 cast(null as DOUBLE) then ref_0.student_id else ref_0.student_id end
        ))