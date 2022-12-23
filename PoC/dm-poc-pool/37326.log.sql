WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c1 as c2, 
    subq_0.c1 as c3, 
    subq_0.c0 as c4, 
    case when subq_0.c0 is not NULL then (select student_id from students)
         else (select student_id from students)
         end
       as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7, 
    subq_0.c1 as c8, 
    subq_0.c1 as c9, 
    subq_0.c0 as c10, 
    (select student_id from students)
       as c11, 
    subq_0.c0 as c12, 
    subq_0.c0 as c13, 
    subq_0.c1 as c14, 
    subq_0.c1 as c15, 
    80 as c16, 
    (select student_id from students)
       as c17
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_1.student_id2 as c1, 
                  ref_1.student_id2 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_0.student_id2 as c4, 
                  ref_0.student_id as c5, 
                  ref_1.student_id as c6, 
                  ref_1.student_id2 as c7, 
                  ref_1.student_id as c8
                from 
                  students as ref_1
                where ref_0.student_id LIKE
-- 1361833184
 ref_1.student_id2) then ref_0.student_id2 else ref_0.student_id2 end
             as c0, 
          38 as c1
        from 
          students as ref_0
        where cast(nullif(ref_0.student_id,
            ref_0.student_id) as DOUBLE) MOD
-- 1867682178
 ref_0.student_id) as subq_0
  where case when cast(null as DOUBLE) LIKE
-- 1361833184
 subq_0.c0 then case when cast(nullif(cast(null as DOUBLE),
            (select student_id from students)
              ) as DOUBLE) <>
-- 351508362
 cast(null as DOUBLE) then CONCAT
-- 1168921787
(
          cast(subq_0.c0 as TEXT),
          cast(subq_0.c0 as TEXT)) else CONCAT
-- 1168921787
(
          cast(subq_0.c0 as TEXT),
          cast(subq_0.c0 as TEXT)) end
         else case when cast(nullif(cast(null as DOUBLE),
            (select student_id from students)
              ) as DOUBLE) <>
-- 351508362
 cast(null as DOUBLE) then CONCAT
-- 1168921787
(
          cast(subq_0.c0 as TEXT),
          cast(subq_0.c0 as TEXT)) else CONCAT
-- 1168921787
(
          cast(subq_0.c0 as TEXT),
          cast(subq_0.c0 as TEXT)) end
         end
       >=
-- 402883341
 cast(null as DOUBLE)), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    subq_1.c0 as c1
  from 
    (select  
          50 as c0, 
          ref_4.student_id2 as c1
        from 
          students as ref_2
                inner join students as ref_3
                on (ref_3.student_id is not NULL)
              inner join students as ref_4
              on (ref_2.student_id = ref_4.student_id )
            right join students as ref_5
            on (ref_4.student_id <
-- 220136823
 cast(null as DOUBLE))
        where ref_2.student_id LIKE
-- 1014708784
 ref_4.student_id) as subq_1
  where subq_1.c0 is not NULL)
select  
    subq_2.c9 as c0, 
    ref_6.c0 as c1, 
    subq_2.c2 as c2, 
    subq_3.c11 as c3, 
    ref_7.student_id as c4, 
    subq_2.c2 as c5, 
    ref_7.student_id as c6, 
    subq_3.c10 as c7, 
    subq_2.c6 as c8, 
    subq_2.c1 as c9, 
    subq_3.c3 as c10, 
    cast(coalesce(subq_3.c1,
      ref_6.c1) as INT) as c11, 
    (select student_id2 from students)
       as c12, 
    subq_3.c13 as c13, 
    ref_6.c0 as c14, 
    subq_3.c5 as c15, 
    ref_6.c0 as c16, 
    ref_6.c0 as c17, 
    ref_6.c1 as c18, 
    ref_7.student_id as c19
  from 
    jennifer_1 as ref_6
          inner join students as ref_7
          on ((((ref_7.student_id =
-- 1301634171
 ref_7.student_id) 
                  or ((1<>1))) 
                or (ref_7.student_id LIKE
-- 1014708784
 ref_7.student_id)) 
              or (ref_7.student_id is not NULL))
        inner join (select  
              (select student_id from students)
                 as c0, 
              ref_8.student_id2 as c1, 
              ref_8.student_id2 as c2, 
              ref_8.student_id2 as c3, 
              ref_8.student_id2 as c4, 
              (select student_id2 from students)
                 as c5, 
              ref_8.student_id as c6, 
              ref_8.student_id as c7, 
              ref_8.student_id as c8, 
              ref_8.student_id2 as c9, 
              (select student_id2 from students)
                 as c10
            from 
              students as ref_8
            where ref_8.student_id2 is not NULL) as subq_2
        on (ref_6.c0 is NULL)
      inner join (select  
            ref_10.c16 as c0, 
            ref_10.c15 as c1, 
            ref_10.c14 as c2, 
            ref_10.c1 as c3, 
            ref_10.c7 as c4, 
            ref_10.c17 as c5, 
            ref_9.student_id as c6, 
            ref_9.student_id as c7, 
            ref_9.student_id as c8, 
            ref_9.student_id2 as c9, 
            ref_9.student_id2 as c10, 
            ref_9.student_id2 as c11, 
            ref_10.c2 as c12, 
            ref_9.student_id as c13
          from 
            students as ref_9
              right join jennifer_0 as ref_10
              on (ref_10.c17 <=
-- 448114251
 ref_10.c11)
          where (1=1)) as subq_3
      on ((subq_2.c7 is not NULL) 
          or (subq_2.c6 <
-- 220136823
 subq_3.c5))
  where subq_3.c5 >=
-- 402883341
 ref_7.student_id
