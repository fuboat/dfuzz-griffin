WITH 
jennifer_0 AS (select  
    3 as c0, 
    ref_0.student_id as c1, 
    (select student_id from students)
       as c2, 
    (select student_id from students)
       as c3, 
    ref_0.student_id as c4, 
    ref_0.student_id2 as c5, 
    ref_0.student_id2 as c6, 
    ref_0.student_id as c7, 
    ref_0.student_id2 as c8, 
    ref_0.student_id2 as c9
  from 
    students as ref_0
  where ref_0.student_id <=
-- 376291125
 ref_0.student_id), 

jennifer_1 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          ref_1.student_id as c0, 
          cast(coalesce(ref_1.student_id2,
            ref_1.student_id2) as TEXT) as c1, 
          ref_1.student_id as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id2 as c4, 
          case when EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_1.student_id2 as c1, 
                  ref_1.student_id as c2
                from 
                  students as ref_2
                where ref_2.student_id2 LIKE
-- 1767261420
 ref_1.student_id2) then ref_1.student_id else ref_1.student_id end
             as c5
        from 
          students as ref_1
        where cast(nullif(ref_1.student_id,
            ref_1.student_id) as DOUBLE) >
-- 977987422
 ref_1.student_id) as subq_0
  where case when subq_0.c5 LIKE
-- 369618236
 subq_0.c4 then ROUND
-- 418775270
(
        cast(subq_0.c5 as DOUBLE),
        cast(subq_0.c1 as TEXT)) else ROUND
-- 418775270
(
        cast(subq_0.c5 as DOUBLE),
        cast(subq_0.c1 as TEXT)) end
       <=
-- 376291125
 subq_0.c5)
select  
    subq_1.c0 as c0
  from 
    (select  
          ref_4.student_id2 as c0
        from 
          students as ref_3
            inner join students as ref_4
              inner join students as ref_5
                left join students as ref_6
                  left join jennifer_0 as ref_7
                  on ((cast(null as DOUBLE) MOD
-- 2093428923
 ref_7.c2) 
                      and (ref_7.c7 =
-- 195958573
 ref_7.c3))
                on ((ref_7.c1 >=
-- 498900178
 ref_7.c4) 
                    or ((select student_id from students)
                         >=
-- 498900178
 ref_7.c7))
              on (ref_4.student_id is not NULL)
            on (EXISTS (
                select  
                    ref_6.student_id2 as c0
                  from 
                    jennifer_1 as ref_8
                  where (ref_4.student_id2 LIKE
-- 1767261420
 ref_4.student_id2) 
                    or (EXISTS (
                      select  
                          ref_7.c6 as c0, 
                          ref_6.student_id2 as c1
                        from 
                          students as ref_9
                        where ((ref_9.student_id =
-- 195958573
 ref_5.student_id) 
                            or (ref_8.c0 is not NULL)) 
                          and (ref_6.student_id2 is not NULL)))))
        where (ref_7.c6 LIKE
-- 1767261420
 ref_6.student_id2) 
          and (ref_5.student_id !=
-- 829056151
 (select student_id from students)
              )) as subq_1
  where subq_1.c0 is not NULL
