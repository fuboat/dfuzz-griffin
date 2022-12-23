WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_0.student_id as c0, 
                    ref_1.student_id as c1, 
                    ref_0.student_id2 as c2
                  from 
                    students as ref_1
                  where ref_1.student_id LIKE
-- 1178641342
 ref_1.student_id2)) 
              and (ref_0.student_id >=
-- 2064440178
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id2 as c1
        from 
          students as ref_0
        where ref_0.student_id <=
-- 271247730
 ref_0.student_id) as subq_0
  where subq_0.c0 <
-- 547305418
 subq_0.c0)
select  
    subq_1.c2 as c0, 
    subq_1.c4 as c1, 
    subq_1.c1 as c2, 
    subq_1.c5 as c3, 
    subq_1.c1 as c4, 
    subq_1.c0 as c5, 
    19 as c6, 
    subq_1.c1 as c7, 
    subq_1.c5 as c8, 
    subq_1.c4 as c9, 
    subq_1.c3 as c10, 
    subq_1.c3 as c11, 
    subq_1.c2 as c12, 
    97 as c13, 
    subq_1.c0 as c14, 
    subq_1.c0 as c15, 
    subq_1.c3 as c16, 
    (select student_id from students)
       as c17
  from 
    (select  
          ref_5.student_id as c0, 
          ref_4.student_id as c1, 
          ref_4.student_id as c2, 
          ref_2.student_id as c3, 
          (select student_id2 from students)
             as c4, 
          ref_5.student_id as c5
        from 
          students as ref_2
            inner join students as ref_3
                left join students as ref_4
                on ((1=1))
              inner join students as ref_5
              on (EXISTS (
                  select  
                      ref_3.student_id as c0
                    from 
                      jennifer_0 as ref_6
                    where ref_5.student_id <>
-- 1610885833
 ref_6.c1))
            on (EXISTS (
                select  
                    ref_5.student_id as c0, 
                    (select student_id from students)
                       as c1, 
                    ref_7.student_id2 as c2, 
                    ref_2.student_id as c3, 
                    ref_7.student_id as c4, 
                    ref_7.student_id as c5, 
                    ref_5.student_id as c6, 
                    83 as c7, 
                    ref_5.student_id2 as c8, 
                    ref_5.student_id as c9, 
                    ref_2.student_id as c10, 
                    ref_7.student_id2 as c11
                  from 
                    students as ref_7
                  where ref_4.student_id >=
-- 2064440178
 ref_5.student_id))
        where (ref_4.student_id >
-- 608005193
 ref_2.student_id) 
          or ((cast(null as DOUBLE) ==
-- 1549708776
 cast(null as DOUBLE)) 
            or (ref_2.student_id is not NULL))) as subq_1
  where subq_1.c1 is NULL
