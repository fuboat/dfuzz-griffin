WITH 
jennifer_0 AS (select  
    CEILING
-- 6046380
(
      cast(subq_0.c0 as DOUBLE)) as c0, 
    subq_0.c0 as c1
  from 
    (select  
          case when EXISTS (
              select  
                  20 as c0
                from 
                  students as ref_1
                where (ref_0.student_id2 LIKE
-- 1652743364
 ref_1.student_id) 
                  and ((1=1))) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_0.student_id as c0, 
              ref_0.student_id2 as c1, 
              ref_3.student_id as c2, 
              (select student_id from students)
                 as c3, 
              ref_0.student_id as c4, 
              ref_0.student_id2 as c5, 
              ref_2.student_id as c6
            from 
              students as ref_2
                inner join students as ref_3
                on (ref_0.student_id ==
-- 646346768
 ref_2.student_id)
            where ref_2.student_id ==
-- 646346768
 ref_0.student_id)) as subq_0
  where case when subq_0.c0 is NULL then cast(nullif(subq_0.c0,
        case when ((subq_0.c0 <=
-- 109987193
 subq_0.c0) 
              and ((subq_0.c0 LIKE
-- 1870464947
 cast(null as TEXT)) 
                or (subq_0.c0 >=
-- 1500758826
 subq_0.c0))) 
            or (subq_0.c0 is not NULL) then subq_0.c0 else subq_0.c0 end
          ) as DOUBLE) else cast(nullif(subq_0.c0,
        case when ((subq_0.c0 <=
-- 109987193
 subq_0.c0) 
              and ((subq_0.c0 LIKE
-- 1870464947
 cast(null as TEXT)) 
                or (subq_0.c0 >=
-- 1500758826
 subq_0.c0))) 
            or (subq_0.c0 is not NULL) then subq_0.c0 else subq_0.c0 end
          ) as DOUBLE) end
       <
-- 412164681
 (select student_id from students)
      )
select  
    (select student_id from students)
       as c0, 
    case when ((subq_1.c5 LIKE
-- 1652743364
 subq_1.c2) 
          and (EXISTS (
            select  
                ref_5.c1 as c0
              from 
                jennifer_0 as ref_5
              where (ref_5.c1 LIKE
-- 1870464947
 subq_1.c3) 
                or (subq_1.c6 LIKE
-- 890117155
 ref_5.c1)))) 
        and (subq_1.c6 LIKE
-- 1870464947
 subq_1.c3) then subq_1.c6 else subq_1.c6 end
       as c1, 
    subq_1.c7 as c2, 
    subq_1.c6 as c3, 
    subq_1.c5 as c4, 
    subq_1.c7 as c5, 
    subq_1.c3 as c6, 
    cast(nullif(subq_1.c0,
      subq_1.c2) as DOUBLE) as c7, 
    subq_1.c8 as c8, 
    subq_1.c5 as c9, 
    subq_1.c5 as c10, 
    subq_1.c5 as c11
  from 
    (select  
          ref_4.student_id as c0, 
          ref_4.student_id as c1, 
          (select student_id from students)
             as c2, 
          ref_4.student_id2 as c3, 
          ref_4.student_id2 as c4, 
          ref_4.student_id2 as c5, 
          ref_4.student_id as c6, 
          77 as c7, 
          ref_4.student_id2 as c8, 
          ref_4.student_id as c9
        from 
          students as ref_4
        where case when ref_4.student_id >=
-- 1500758826
 ref_4.student_id then ref_4.student_id else ref_4.student_id end
             is not NULL) as subq_1
  where subq_1.c2 ==
-- 646346768
 subq_1.c6
