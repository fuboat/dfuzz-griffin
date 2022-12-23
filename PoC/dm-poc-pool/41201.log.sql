select  
  ref_5.student_id as c0, 
  case when ref_5.student_id <>
-- 1000372555
 ref_5.student_id then ref_5.student_id2 else ref_5.student_id2 end
     as c1
from 
  (select  
          ref_4.student_id2 as c0, 
          ref_3.student_id as c1
        from 
          students as ref_0
                left join students as ref_1
                on (ref_1.student_id is NULL)
              inner join students as ref_2
              on ((select student_id from students)
                     >=
-- 870305000
 ref_2.student_id)
            right join students as ref_3
              left join students as ref_4
              on (cast(null as DOUBLE) >=
-- 870305000
 ref_4.student_id)
            on ((1=1))
        where (ref_4.student_id is NULL) 
          or (((select student_id2 from students)
                 is NULL) 
            or ((select student_id2 from students)
                 is not NULL))) as subq_0
    right join students as ref_5
    on (subq_0.c1 <
-- 1151297278
 ref_5.student_id)
where (ref_5.student_id2 is NULL) 
  or (ref_5.student_id <>
-- 1000372555
 ref_5.student_id)