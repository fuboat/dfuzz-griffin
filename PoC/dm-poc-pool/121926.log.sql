WITH 
jennifer_0 AS (select  
    86 as c0
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3, 
          32 as c4, 
          case when EXISTS (
              select  
                  (select student_id2 from students)
                     as c0
                from 
                  students as ref_1
                where ref_1.student_id2 LIKE
-- 1652743364
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c5, 
          ref_0.student_id2 as c6
        from 
          students as ref_0
        where ref_0.student_id <
-- 412164681
 ref_0.student_id) as subq_0
  where subq_0.c5 LIKE
-- 1870464947
 subq_0.c6)
select  
    subq_1.c7 as c0
  from 
    (select  
          ref_2.c0 as c0, 
          ref_2.c0 as c1, 
          ref_2.c0 as c2, 
          ref_2.c0 as c3, 
          ref_2.c0 as c4, 
          ref_2.c0 as c5, 
          ref_2.c0 as c6, 
          ref_2.c0 as c7, 
          ref_2.c0 as c8, 
          ref_2.c0 as c9, 
          ref_2.c0 as c10
        from 
          jennifer_0 as ref_2
        where (1<>1)) as subq_1
  where ((case when (subq_1.c2 is NULL) 
            or (EXISTS (
              select  
                  subq_1.c3 as c0, 
                  subq_1.c1 as c1
                from 
                  jennifer_0 as ref_3
                where cast(null as DOUBLE) <=
-- 109987193
 cast(null as DOUBLE))) then (select student_id from students)
             else (select student_id from students)
             end
           MOD
-- 439148632
 (select student_id from students)
          ) 
      or (case when cast(null as DOUBLE) <>
-- 1931875017
 cast(null as DOUBLE) then cast(null as DOUBLE) else cast(null as DOUBLE) end
           LIKE
-- 1870464947
 cast(null as TEXT))) 
    and (case when EXISTS (
          select  
              ref_4.student_id2 as c0, 
              ref_5.student_id2 as c1, 
              subq_1.c10 as c2, 
              ref_4.student_id2 as c3, 
              ref_5.student_id2 as c4, 
              ref_4.student_id2 as c5, 
              subq_1.c3 as c6, 
              (select student_id from students)
                 as c7, 
              ref_5.student_id2 as c8, 
              ref_4.student_id2 as c9, 
              subq_1.c7 as c10
            from 
              students as ref_4
                right join students as ref_5
                on ((1=1))
            where ref_4.student_id2 is not NULL) then cast(null as DOUBLE) else cast(null as DOUBLE) end
         MOD
-- 439148632
 (select student_id from students)
        )
