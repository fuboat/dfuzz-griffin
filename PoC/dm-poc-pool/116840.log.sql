WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    CHARACTER_LENGTH
-- 2134627803
(
      cast(subq_0.c1 as TEXT)) as c1
  from 
    (select  
          46 as c0, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_1.student_id as c1, 
                  (select student_id from students)
                     as c2, 
                  ref_1.student_id as c3
                from 
                  students as ref_1
                where ref_1.student_id LIKE
-- 1392042210
 ref_0.student_id) then ref_0.student_id2 else ref_0.student_id2 end
             as c1, 
          ref_0.student_id as c2
        from 
          students as ref_0
        where (ref_0.student_id2 LIKE
-- 2111866225
 ref_0.student_id2) 
          and (ref_0.student_id LIKE
-- 252818718
 ref_0.student_id2)) as subq_0
  where (subq_0.c2 =
-- 815859315
 subq_0.c2) 
    or (EXISTS (
      select  
          subq_0.c2 as c0, 
          subq_0.c1 as c1, 
          subq_0.c1 as c2, 
          subq_0.c1 as c3, 
          subq_0.c0 as c4, 
          86 as c5
        from 
          students as ref_2
        where subq_0.c0 is not NULL)))
select  
    subq_1.c0 as c0, 
    subq_1.c1 as c1, 
    case when subq_1.c0 LIKE
-- 111343390
 ref_3.student_id then cast(coalesce(ref_3.student_id2,
        ref_3.student_id2) as TEXT) else cast(coalesce(ref_3.student_id2,
        ref_3.student_id2) as TEXT) end
       as c2
  from 
    students as ref_3
      left join (select  
            ref_5.c0 as c0, 
            ref_4.c1 as c1
          from 
            jennifer_0 as ref_4
              left join jennifer_0 as ref_5
              on ((select student_id from students)
                     >
-- 1368676368
 (select student_id from students)
                    )
          where (cast(null as DOUBLE) <=
-- 460431190
 cast(null as DOUBLE)) 
            and (ref_5.c0 LIKE
-- 111343390
 cast(null as DOUBLE))) as subq_1
      on ((subq_1.c0 is not NULL) 
          or (ref_3.student_id =
-- 815859315
 ref_3.student_id))
  where ref_3.student_id !=
-- 652055793
 ref_3.student_id
