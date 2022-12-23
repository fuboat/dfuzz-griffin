select  
  subq_0.c0 as c0, 
  case when subq_0.c0 is NULL then subq_0.c1 else subq_0.c1 end
     as c1, 
  subq_0.c0 as c2, 
  12 as c3
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id2 as c1
      from 
        students as ref_0
      where ((select student_id from students)
             is NULL) 
        or (((select student_id from students)
               is not NULL) 
          or ((select student_id from students)
               >
-- 133319862
 ref_0.student_id))) as subq_0
where ((EXISTS (
      select  
          subq_0.c0 as c0, 
          ref_1.student_id as c1, 
          ref_1.student_id2 as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id as c4, 
          subq_0.c0 as c5, 
          subq_0.c0 as c6, 
          ref_1.student_id2 as c7, 
          ref_1.student_id as c8, 
          subq_0.c0 as c9
        from 
          students as ref_1
        where ref_1.student_id !=
-- 1042137798
 ref_1.student_id)) 
    and (EXISTS (
      select  
          ref_2.student_id2 as c0, 
          subq_0.c0 as c1, 
          subq_0.c0 as c2, 
          subq_0.c0 as c3
        from 
          students as ref_2
        where (ref_2.student_id2 LIKE
-- 926987596
 subq_0.c1) 
          or (((1=1)) 
            or ((1=1)))))) 
  and (((select student_id from students)
         MOD
-- 1596390851
 case when UNHEX
-- 1712266541
(
            cast(subq_0.c1 as TEXT)) LIKE
-- 1694539746
 cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as DOUBLE) then (select student_id from students)
           else (select student_id from students)
           end
        ) 
    and ((subq_0.c1 is not NULL) 
      or (subq_0.c0 is NULL)))