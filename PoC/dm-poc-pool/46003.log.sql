WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    POSITION
-- 1966373304
(
      cast(cast(null as DOUBLE) as DOUBLE),
      cast(FROM_UNIXTIME
-- 264847028
(
        cast(subq_0.c0 as DOUBLE),
        cast((select student_id2 from students)
           as TEXT)) as TEXT)) as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    64 as c6, 
    subq_0.c0 as c7, 
    subq_0.c0 as c8, 
    cast(coalesce(case when subq_0.c0 <=
-- 1951841513
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
        ,
      subq_0.c0) as DOUBLE) as c9, 
    subq_0.c0 as c10, 
    subq_0.c0 as c11, 
    subq_0.c0 as c12, 
    subq_0.c0 as c13, 
    subq_0.c0 as c14, 
    FROM_UNIXTIME
-- 190301616
(
      cast(subq_0.c0 as DOUBLE),
      cast(subq_0.c0 as DOUBLE)) as c15, 
    subq_0.c0 as c16, 
    subq_0.c0 as c17
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_1.student_id as c1, 
                  ref_1.student_id as c2, 
                  (select student_id from students)
                     as c3, 
                  ref_0.student_id as c4, 
                  ref_0.student_id2 as c5, 
                  ref_1.student_id as c6
                from 
                  students as ref_1
                where ref_1.student_id2 LIKE
-- 2032860544
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ref_0.student_id <=
-- 1951841513
 ref_0.student_id) as subq_0
  where ((subq_0.c0 >
-- 181814414
 subq_0.c0) 
      and ((1=1))) 
    or (subq_0.c0 MOD
-- 983445993
 subq_0.c0))
select  
    subq_1.c6 as c0, 
    ref_5.c8 as c1, 
    ref_5.c11 as c2
  from 
    (select  
            ref_3.student_id2 as c0, 
            ref_3.student_id2 as c1, 
            ref_2.student_id2 as c2, 
            ref_2.student_id2 as c3, 
            3 as c4, 
            ref_3.student_id as c5, 
            ref_3.student_id as c6, 
            ref_2.student_id2 as c7, 
            ref_3.student_id2 as c8
          from 
            students as ref_2
              inner join students as ref_3
              on (ref_3.student_id LIKE
-- 558490433
 ref_3.student_id2)
          where (EXISTS (
              select  
                  ref_3.student_id2 as c0, 
                  ref_2.student_id as c1, 
                  ref_2.student_id as c2, 
                  ref_2.student_id as c3, 
                  ref_4.student_id2 as c4
                from 
                  students as ref_4
                where ref_4.student_id >=
-- 1366511134
 ref_4.student_id)) 
            and (ref_2.student_id <>
-- 1454224134
 ref_2.student_id)) as subq_1
      inner join jennifer_0 as ref_5
      on (ref_5.c9 LIKE
-- 1967075485
 ref_5.c2)
  where ref_5.c15 is NULL
