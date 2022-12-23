select  
  subq_0.c0 as c0, 
  ref_0.student_id as c1, 
  ref_0.student_id2 as c2, 
  cast(coalesce(ref_0.student_id,
    ref_0.student_id) as DOUBLE) as c3, 
  ref_0.student_id2 as c4, 
  (select student_id2 from students)
     as c5, 
  (select student_id from students)
     as c6, 
  ref_0.student_id as c7
from 
  students as ref_0
    inner join (select  
          ref_1.student_id as c0
        from 
          students as ref_1
        where ((ref_1.student_id is not NULL) 
            and (((ref_1.student_id2 is NULL) 
                or ((select student_id from students)
                     <=
-- 1981451587
 ref_1.student_id)) 
              and (ref_1.student_id2 is not NULL))) 
          or (((select student_id2 from students)
                 is not NULL) 
            or ((select student_id2 from students)
                 is NULL))) as subq_0
    on ((1=1))
where (ref_0.student_id <=
-- 1981451587
 cast(coalesce(ref_0.student_id,
      ref_0.student_id) as DOUBLE)) 
  or ((ref_0.student_id !=
-- 2015300301
 ref_0.student_id) 
    and ((1=1)))