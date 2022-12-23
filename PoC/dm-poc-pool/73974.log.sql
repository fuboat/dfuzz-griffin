WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    LTRIM
-- 2011021250
(
      cast((select student_id from students)
         as DOUBLE)) as c1, 
    (select student_id2 from students)
       as c2, 
    subq_0.c0 as c3, 
    (select student_id2 from students)
       as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6
  from 
    (select  
          ref_0.student_id as c0
        from 
          students as ref_0
        where cast(null as DOUBLE) <=
-- 530497042
 ref_0.student_id) as subq_0
  where subq_0.c0 is NULL)
select  
    ref_2.student_id as c0, 
    ref_1.student_id2 as c1, 
    ref_1.student_id as c2, 
    ref_1.student_id2 as c3, 
    ref_2.student_id2 as c4, 
    ref_2.student_id as c5, 
    ref_2.student_id2 as c6
  from 
    students as ref_1
      left join students as ref_2
      on ((ref_2.student_id !=
-- 335580561
 ref_2.student_id) 
          and (ref_2.student_id <
-- 1816591832
 ref_2.student_id))
  where ((select student_id from students)
         is not NULL) 
    or (((select student_id from students)
           is NULL) 
      or ((ref_1.student_id >
-- 1283603047
 (select student_id from students)
            ) 
        or (ExtractValue
-- 894803584
(
            cast(ref_2.student_id as DOUBLE),
            cast(ref_2.student_id2 as TEXT)) <
-- 1816591832
 (select student_id from students)
            )))
