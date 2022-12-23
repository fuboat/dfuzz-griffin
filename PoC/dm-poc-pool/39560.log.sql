WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c9 as c1
  from 
    (select  
          ref_0.student_id2 as c0, 
          WEEKDAY
-- 2134113236
(
            cast(ref_0.student_id2 as TEXT)) as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_0.student_id as c1, 
                  ref_1.student_id2 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_0.student_id2 as c4, 
                  ref_0.student_id2 as c5
                from 
                  students as ref_1
                where ref_1.student_id LIKE
-- 1623804486
 ref_0.student_id2) then ref_0.student_id else ref_0.student_id end
             as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id as c10, 
          ref_0.student_id2 as c11, 
          ref_0.student_id as c12
        from 
          students as ref_0
        where ref_0.student_id2 is not NULL) as subq_0
  where EXISTS (
    select  
        subq_0.c7 as c0, 
        subq_0.c5 as c1, 
        ref_2.student_id as c2, 
        ref_2.student_id2 as c3, 
        subq_0.c4 as c4, 
        subq_0.c5 as c5, 
        ref_2.student_id2 as c6
      from 
        students as ref_2
      where subq_0.c1 <>
-- 1764892438
 subq_0.c3))
select  
    cast(coalesce(subq_1.c1,
      subq_1.c3) as DOUBLE) as c0, 
    subq_1.c5 as c1, 
    subq_1.c5 as c2, 
    subq_1.c0 as c3, 
    (select student_id from students)
       as c4
  from 
    (select  
          ref_4.student_id as c0, 
          ref_4.student_id as c1, 
          57 as c2, 
          ref_9.student_id as c3, 
          ref_7.student_id2 as c4, 
          ref_3.c1 as c5
        from 
          jennifer_0 as ref_3
              inner join students as ref_4
                left join jennifer_0 as ref_5
                on (ref_4.student_id >=
-- 707184680
 ref_4.student_id)
              on ((EXISTS (
                    select  
                        ref_3.c1 as c0
                      from 
                        students as ref_6
                      where (1=1))) 
                  and ((select student_id from students)
                       >
-- 306851320
 ref_4.student_id))
            inner join students as ref_7
                right join students as ref_8
                on (ref_8.student_id >
-- 306851320
 ref_7.student_id)
              right join students as ref_9
              on ((1<>1))
            on (ref_8.student_id ==
-- 1031207394
 ref_7.student_id)
        where (EXISTS (
            select  
                ref_4.student_id as c0, 
                ref_9.student_id as c1
              from 
                students as ref_10
                  inner join students as ref_11
                  on (((ref_7.student_id =
-- 764851988
 ref_7.student_id) 
                        or (cast(null as DOUBLE) <=
-- 102524643
 ref_7.student_id)) 
                      or (ref_7.student_id LIKE
-- 2145854098
 ref_4.student_id))
              where ((ref_9.student_id MOD
-- 493886463
 ref_11.student_id) 
                  or ((cast(null as DOUBLE) =
-- 764851988
 ref_11.student_id) 
                    and (EXISTS (
                      select  
                          ref_3.c1 as c0, 
                          ref_8.student_id2 as c1, 
                          ref_8.student_id as c2, 
                          ref_7.student_id as c3, 
                          ref_7.student_id as c4, 
                          ref_9.student_id as c5, 
                          ref_10.student_id as c6, 
                          ref_12.student_id2 as c7, 
                          ref_7.student_id2 as c8, 
                          ref_7.student_id2 as c9, 
                          ref_9.student_id2 as c10, 
                          ref_12.student_id2 as c11, 
                          ref_3.c1 as c12, 
                          (select student_id2 from students)
                             as c13
                        from 
                          students as ref_12
                        where ref_8.student_id2 LIKE
-- 110993018
 cast(null as DOUBLE))))) 
                and (ref_4.student_id is not NULL))) 
          and (EXISTS (
            select  
                ref_8.student_id as c0, 
                ref_7.student_id2 as c1, 
                ref_8.student_id as c2
              from 
                students as ref_13
              where ref_7.student_id is not NULL))) as subq_1
  where subq_1.c1 is NULL
