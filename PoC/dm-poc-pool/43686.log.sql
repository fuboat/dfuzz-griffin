WITH 
jennifer_0 AS (select  
    subq_0.c6 as c0, 
    subq_0.c3 as c1, 
    subq_0.c1 as c2, 
    subq_0.c7 as c3, 
    subq_0.c11 as c4, 
    (select student_id2 from students)
       as c5, 
    (select student_id2 from students)
       as c6
  from 
    (select  
          (select student_id2 from students)
             as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id as c8, 
          (select student_id2 from students)
             as c9, 
          ref_0.student_id as c10, 
          ref_0.student_id as c11, 
          case when (ref_0.student_id is NULL) 
              or (ref_0.student_id2 is NULL) then (select student_id from students)
               else (select student_id from students)
               end
             as c12, 
          cast(coalesce(ref_0.student_id2,
            cast(null as TEXT)) as TEXT) as c13, 
          17 as c14, 
          ref_0.student_id as c15, 
          ref_0.student_id2 as c16, 
          cast(coalesce(ref_0.student_id2,
            ref_0.student_id2) as TEXT) as c17
        from 
          students as ref_0
        where ref_0.student_id2 is NULL) as subq_0
  where subq_0.c1 >
-- 181814414
 subq_0.c8), 

jennifer_1 AS (select  
    subq_1.c0 as c0
  from 
    (select  
            (select student_id2 from students)
               as c0, 
            ref_2.student_id as c1
          from 
            students as ref_1
              inner join students as ref_2
              on (EXISTS (
                  select  
                      ref_2.student_id as c0, 
                      ref_1.student_id2 as c1, 
                      ref_3.student_id2 as c2, 
                      61 as c3, 
                      9 as c4, 
                      ref_1.student_id as c5, 
                      ref_2.student_id2 as c6, 
                      ref_1.student_id as c7, 
                      ref_2.student_id2 as c8, 
                      ref_2.student_id as c9
                    from 
                      students as ref_3
                    where ref_3.student_id >=
-- 1366511134
 ref_1.student_id))
          where ref_2.student_id <=
-- 1951841513
 ref_1.student_id) as subq_1
      left join (select  
            ref_4.student_id2 as c0
          from 
            students as ref_4
          where ref_4.student_id2 is NULL) as subq_2
      on (subq_1.c1 >
-- 181814414
 subq_1.c1)
  where (subq_1.c1 !=
-- 2071711613
 subq_1.c1) 
    or (subq_1.c1 >=
-- 1366511134
 subq_1.c1)), 

jennifer_2 AS (select  
    subq_3.c3 as c0
  from 
    (select  
          ref_5.student_id as c0, 
          ref_5.student_id as c1, 
          ref_5.student_id2 as c2, 
          ref_5.student_id as c3, 
          ref_5.student_id as c4, 
          case when EXISTS (
              select  
                  ref_6.student_id as c0, 
                  ref_5.student_id as c1, 
                  (select student_id2 from students)
                     as c2, 
                  ref_5.student_id as c3, 
                  ref_5.student_id as c4
                from 
                  students as ref_6
                where (ref_5.student_id LIKE
-- 1967075485
 ref_5.student_id) 
                  or (ref_6.student_id LIKE
-- 1967075485
 ref_5.student_id)) then ref_5.student_id2 else ref_5.student_id2 end
             as c5, 
          ref_5.student_id as c6
        from 
          students as ref_5
        where ref_5.student_id ==
-- 699780395
 ref_5.student_id) as subq_3
  where (EXISTS (
      select  
          ref_7.student_id2 as c0, 
          subq_3.c6 as c1, 
          58 as c2, 
          subq_3.c4 as c3, 
          subq_3.c5 as c4, 
          ref_7.student_id2 as c5, 
          subq_3.c6 as c6, 
          ref_7.student_id2 as c7, 
          87 as c8, 
          ref_7.student_id as c9, 
          ref_7.student_id2 as c10, 
          subq_3.c6 as c11, 
          ref_7.student_id as c12
        from 
          students as ref_7
        where ((subq_3.c0 >
-- 181814414
 subq_3.c1) 
            and (ref_7.student_id >
-- 181814414
 ref_7.student_id)) 
          and (EXISTS (
            select  
                ref_8.student_id as c0, 
                ref_7.student_id2 as c1, 
                ref_7.student_id2 as c2, 
                ref_7.student_id2 as c3
              from 
                students as ref_8
              where ref_8.student_id2 is NULL)))) 
    or (subq_3.c3 <>
-- 1454224134
 subq_3.c3)), 

jennifer_3 AS (select  
    ref_9.student_id as c0, 
    ref_9.student_id as c1
  from 
    students as ref_9
  where ref_9.student_id2 LIKE
-- 2032860544
 SUBSTR
-- 1263593615
(
      cast(ref_9.student_id as DOUBLE),
      cast(ref_9.student_id as DOUBLE)))
select  
    subq_4.c1 as c0, 
    subq_4.c0 as c1, 
    subq_4.c0 as c2, 
    subq_4.c1 as c3, 
    subq_4.c1 as c4, 
    subq_4.c2 as c5, 
    cast(nullif(subq_4.c1,
      59) as INT) as c6, 
    subq_4.c2 as c7, 
    (select student_id from students)
       as c8
  from 
    (select  
          ref_10.c1 as c0, 
          20 as c1, 
          ref_10.c0 as c2
        from 
          jennifer_3 as ref_10
        where EXISTS (
          select  
              ref_11.c0 as c0, 
              ref_11.c0 as c1, 
              ref_10.c1 as c2
            from 
              jennifer_2 as ref_11
            where ref_10.c0 <=
-- 1951841513
 ref_10.c0)) as subq_4
  where subq_4.c2 >=
-- 1366511134
 subq_4.c0
