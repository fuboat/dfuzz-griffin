select  
  ref_0.student_id2 as c0, 
  subq_0.c0 as c1, 
  (select student_id from students)
     as c2
from 
  students as ref_0
    right join (select  
          ref_1.student_id as c0, 
          24 as c1, 
          (select student_id2 from students)
             as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id as c4
        from 
          students as ref_1
        where (1=1)) as subq_0
    on (subq_0.c0 >=
-- 498900178
 subq_0.c0)
where ((((select student_id from students)
           is NULL) 
      or (ref_0.student_id ==
-- 299872531
 (select student_id from students)
          )) 
    or ((select student_id from students)
         is not NULL)) 
  or (case when (1=1) then REGEXP_INSTR
-- 270683403
(
        cast(cast(null as DOUBLE) as DOUBLE),
        cast(ref_0.student_id as DOUBLE)) else REGEXP_INSTR
-- 270683403
(
        cast(cast(null as DOUBLE) as DOUBLE),
        cast(ref_0.student_id as DOUBLE)) end
       LIKE
-- 1730888980
 case when (((select student_id from students)
               >=
-- 498900178
 subq_0.c4) 
          or (subq_0.c0 LIKE
-- 1730888980
 ref_0.student_id)) 
        or ((1<>1)) then subq_0.c0 else subq_0.c0 end
      )