select  
  ref_0.student_id2 as c0, 
  ref_0.student_id as c1, 
  ref_0.student_id2 as c2, 
  ref_0.student_id as c3, 
  ref_0.student_id2 as c4, 
  ref_0.student_id as c5, 
  ref_0.student_id2 as c6, 
  ref_0.student_id as c7, 
  ref_0.student_id2 as c8, 
  ref_0.student_id as c9, 
  ref_0.student_id2 as c10, 
  ref_0.student_id2 as c11, 
  ref_0.student_id as c12, 
  (select student_id2 from students)
     as c13, 
  cast(nullif(ref_0.student_id,
    ref_0.student_id) as DOUBLE) as c14, 
  ref_0.student_id as c15, 
  case when ref_0.student_id2 LIKE
-- 110993018
 ref_0.student_id then ref_0.student_id2 else ref_0.student_id2 end
     as c16, 
  ref_0.student_id2 as c17, 
  ref_0.student_id2 as c18, 
  ref_0.student_id as c19, 
  ref_0.student_id as c20, 
  case when (1=1) then ref_0.student_id else ref_0.student_id end
     as c21, 
  ref_0.student_id as c22, 
  ref_0.student_id2 as c23, 
  LOG
-- 1137638147
(
    cast((select student_id from students)
       as DOUBLE),
    cast(ref_0.student_id as DOUBLE)) as c24, 
  ref_0.student_id2 as c25, 
  ref_0.student_id2 as c26, 
  ref_0.student_id as c27, 
  ref_0.student_id as c28, 
  ref_0.student_id as c29, 
  ref_0.student_id as c30
from 
  students as ref_0
where (((select student_id from students)
         is NULL) 
    or ((select student_id from students)
         is not NULL)) 
  or (ref_0.student_id <
-- 700287639
 (select student_id from students)
      )