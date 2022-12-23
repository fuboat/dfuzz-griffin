select  
  subq_0.c2 as c0, 
  subq_0.c1 as c1, 
  subq_0.c2 as c2, 
  subq_0.c1 as c3, 
  (select student_id2 from students)
     as c4, 
  subq_0.c1 as c5
from 
  (select  
        ref_0.student_id as c0, 
        ref_0.student_id as c1, 
        ref_0.student_id2 as c2
      from 
        students as ref_0
      where ((select student_id from students)
             is NULL) 
        or ((((select student_id from students)
                 is not NULL) 
            or (ref_0.student_id ==
-- 1031207394
 (select student_id from students)
                )) 
          and ((1=1)))) as subq_0
where case when EXISTS (
      select  
          subq_0.c2 as c0, 
          subq_0.c2 as c1, 
          ref_1.student_id2 as c2, 
          ref_1.student_id as c3, 
          subq_0.c0 as c4, 
          ref_1.student_id as c5, 
          subq_0.c0 as c6
        from 
          students as ref_1
        where EXISTS (
          select  
              20 as c0
            from 
              students as ref_2
            where (subq_0.c1 <>
-- 1764892438
 subq_0.c1) 
              or (ref_2.student_id2 is NULL))) then subq_0.c0 else subq_0.c0 end
     <
-- 700287639
 subq_0.c0