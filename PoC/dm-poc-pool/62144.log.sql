WITH 
jennifer_0 AS (select  
    COALESCE
-- 338468398
(
      cast(subq_0.c0 as DOUBLE),
      cast((select student_id from students)
         as DOUBLE)) as c0
  from 
    (select  
          ref_1.student_id as c0, 
          case when EXISTS (
              select  
                  ref_0.student_id2 as c0, 
                  ref_0.student_id as c1, 
                  ref_2.student_id2 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_1.student_id2 as c4
                from 
                  students as ref_2
                where ref_1.student_id2 LIKE
-- 695311102
 ref_2.student_id2) then ref_0.student_id else ref_0.student_id end
             as c1, 
          cast(coalesce(ref_0.student_id2,
            ref_1.student_id2) as TEXT) as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id2 as c4, 
          ref_1.student_id2 as c5
        from 
          students as ref_0
            inner join students as ref_1
            on (ref_1.student_id <
-- 1938088958
 ref_1.student_id)
        where (EXISTS (
            select  
                ref_1.student_id2 as c0, 
                ref_3.student_id as c1
              from 
                students as ref_3
              where cast(null as DOUBLE) >=
-- 617436554
 ref_1.student_id)) 
          and (ref_0.student_id LIKE
-- 1192623476
 ref_1.student_id2)) as subq_0
  where case when EXISTS (
        select  
            68 as c0, 
            ref_4.student_id as c1, 
            subq_0.c1 as c2
          from 
            students as ref_4
          where ((subq_0.c1 is not NULL) 
              and ((ref_4.student_id <
-- 1938088958
 subq_0.c1) 
                or (subq_0.c1 >=
-- 617436554
 subq_0.c0))) 
            or (subq_0.c0 <>
-- 1897091332
 cast(null as DOUBLE))) then subq_0.c1 else subq_0.c1 end
       ==
-- 2121234768
 subq_0.c1)
select  
    subq_1.c2 as c0, 
    ref_5.student_id2 as c1, 
    subq_1.c4 as c2, 
    subq_2.c1 as c3, 
    subq_1.c1 as c4, 
    subq_1.c5 as c5, 
    subq_1.c3 as c6, 
    subq_2.c3 as c7
  from 
    students as ref_5
      inner join (select  
              ref_6.c0 as c0, 
              (select student_id from students)
                 as c1, 
              ref_6.c0 as c2, 
              ref_6.c0 as c3, 
              ref_6.c0 as c4, 
              ref_6.c0 as c5
            from 
              jennifer_0 as ref_6
            where ref_6.c0 is not NULL) as subq_1
        left join (select  
              ref_7.c0 as c0, 
              ref_7.c0 as c1, 
              (select student_id from students)
                 as c2, 
              ref_7.c0 as c3, 
              ref_7.c0 as c4, 
              (select student_id2 from students)
                 as c5
            from 
              jennifer_0 as ref_7
            where (select student_id from students)
                 <=
-- 378219289
 (select student_id from students)
                ) as subq_2
        on (subq_1.c4 = subq_2.c0 )
      on (ref_5.student_id = subq_2.c2 )
  where (1=1)
