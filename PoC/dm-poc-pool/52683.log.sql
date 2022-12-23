WITH 
jennifer_0 AS (select  
    subq_1.c0 as c0, 
    subq_1.c5 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c2 as c4, 
    subq_1.c5 as c5, 
    subq_1.c5 as c6, 
    (select student_id2 from students)
       as c7, 
    (select student_id from students)
       as c8, 
    (select student_id2 from students)
       as c9, 
    subq_1.c2 as c10, 
    subq_1.c7 as c11, 
    subq_1.c5 as c12
  from 
    (select  
          subq_0.c1 as c0, 
          subq_0.c0 as c1, 
          subq_0.c1 as c2, 
          SUBSTRING
-- 1429841549
(
            cast(subq_0.c1 as TEXT)) as c3, 
          subq_0.c2 as c4, 
          subq_0.c0 as c5, 
          subq_0.c1 as c6, 
          subq_0.c1 as c7
        from 
          (select  
                ref_0.student_id as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id as c2
              from 
                students as ref_0
              where ref_0.student_id LIKE
-- 1602182790
 ref_0.student_id2) as subq_0
        where subq_0.c0 <
-- 339335164
 subq_0.c2) as subq_1
  where subq_1.c1 <=
-- 1918386023
 subq_1.c1), 

jennifer_1 AS (select  
    subq_2.c0 as c0, 
    ROUND
-- 1829197086
(
      cast(subq_2.c0 as DOUBLE),
      cast(subq_2.c0 as DOUBLE)) as c1
  from 
    (select  
          case when EXISTS (
              select  
                  (select student_id from students)
                     as c0, 
                  ref_1.student_id2 as c1, 
                  ref_2.student_id as c2, 
                  ref_1.student_id2 as c3, 
                  ref_1.student_id as c4
                from 
                  students as ref_2
                where ref_2.student_id LIKE
-- 1805816260
 ref_1.student_id) then ref_1.student_id else ref_1.student_id end
             as c0
        from 
          students as ref_1
        where ref_1.student_id ==
-- 2063762111
 ref_1.student_id) as subq_2
  where subq_2.c0 <
-- 339335164
 subq_2.c0)
select  
    subq_3.c4 as c0, 
    subq_3.c3 as c1
  from 
    (select  
          ref_3.student_id as c0, 
          ref_5.student_id2 as c1, 
          ref_3.student_id2 as c2, 
          ref_4.student_id as c3, 
          ref_5.student_id as c4, 
          ref_3.student_id2 as c5, 
          ref_5.student_id as c6, 
          ref_3.student_id as c7, 
          (select student_id from students)
             as c8, 
          ref_3.student_id as c9, 
          ref_4.student_id2 as c10, 
          ref_4.student_id as c11, 
          86 as c12, 
          ref_3.student_id2 as c13, 
          ref_5.student_id as c14, 
          ref_4.student_id2 as c15, 
          ref_5.student_id as c16, 
          ref_4.student_id as c17
        from 
          students as ref_3
              right join students as ref_4
              on (((ref_4.student_id is NULL) 
                    or ((ref_3.student_id2 is NULL) 
                      and (ref_4.student_id >
-- 270617569
 ref_3.student_id))) 
                  or (ref_4.student_id LIKE
-- 1805816260
 ref_3.student_id))
            inner join students as ref_5
            on (EXISTS (
                select  
                    ref_6.student_id as c0
                  from 
                    students as ref_6
                  where ref_5.student_id =
-- 1607967721
 ref_6.student_id))
        where cast(null as TEXT) LIKE
-- 481387902
 ref_4.student_id) as subq_3
  where EXISTS (
    select  
        subq_3.c1 as c0, 
        REGEXP_SUBSTR
-- 1212534319
(
          cast(cast(null as DOUBLE) as DOUBLE),
          cast(cast(null as TEXT) as TEXT)) as c1, 
        subq_3.c8 as c2, 
        ref_7.c0 as c3, 
        (select student_id from students)
           as c4, 
        subq_3.c0 as c5, 
        subq_3.c4 as c6, 
        49 as c7, 
        subq_3.c13 as c8
      from 
        jennifer_1 as ref_7
      where cast(coalesce(subq_3.c6,
          subq_3.c8) as DOUBLE) <=
-- 1918386023
 ref_7.c0)
