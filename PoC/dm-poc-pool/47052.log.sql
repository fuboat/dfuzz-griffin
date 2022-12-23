WITH 
jennifer_0 AS (select  
    cast(nullif(subq_0.c0,
      subq_0.c0) as DOUBLE) as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_2.student_id as c1, 
                  ref_2.student_id as c2, 
                  ref_2.student_id2 as c3, 
                  ref_0.student_id as c4, 
                  ref_2.student_id2 as c5, 
                  (select student_id2 from students)
                     as c6, 
                  ref_0.student_id2 as c7
                from 
                  students as ref_2
                where (ref_0.student_id is NULL) 
                  and ((ref_0.student_id MOD
-- 1914603038
 ref_0.student_id) 
                    and (ref_0.student_id2 LIKE
-- 1285461672
 ref_0.student_id2))) then ref_1.student_id else ref_1.student_id end
             as c0
        from 
          students as ref_0
            left join students as ref_1
            on (ref_0.student_id = ref_1.student_id )
        where ref_0.student_id is NULL) as subq_0
  where subq_0.c0 >
-- 387485478
 subq_0.c0), 

jennifer_1 AS (select  
    subq_2.c0 as c0
  from 
    (select  
            ref_5.student_id2 as c0, 
            ref_5.student_id2 as c1, 
            (select student_id from students)
               as c2, 
            ref_5.student_id2 as c3, 
            16 as c4
          from 
            students as ref_3
              left join students as ref_4
                inner join students as ref_5
                on (ref_5.student_id =
-- 1414242453
 ref_4.student_id)
              on (ref_4.student_id MOD
-- 1914603038
 (select student_id from students)
                    )
          where (select student_id from students)
               <>
-- 1214259954
 ref_5.student_id) as subq_1
      inner join (select  
            ref_7.student_id2 as c0, 
            ref_6.student_id2 as c1, 
            ref_6.student_id as c2, 
            ref_6.student_id as c3, 
            23 as c4
          from 
            students as ref_6
              left join students as ref_7
              on (((1<>1)) 
                  or ((ref_7.student_id >
-- 387485478
 ref_7.student_id) 
                    or ((1<>1))))
          where ref_7.student_id2 is NULL) as subq_2
      on ((subq_2.c3 <=
-- 1022185703
 subq_2.c3) 
          and ((EXISTS (
              select  
                  ref_8.student_id2 as c0, 
                  subq_1.c4 as c1, 
                  subq_2.c4 as c2, 
                  subq_1.c1 as c3, 
                  89 as c4, 
                  subq_2.c2 as c5, 
                  ref_8.student_id as c6, 
                  ref_8.student_id as c7, 
                  subq_2.c3 as c8, 
                  (select student_id from students)
                     as c9, 
                  (select student_id2 from students)
                     as c10, 
                  subq_1.c1 as c11, 
                  ref_8.student_id2 as c12, 
                  (select student_id2 from students)
                     as c13, 
                  subq_2.c3 as c14
                from 
                  students as ref_8
                where subq_1.c2 !=
-- 1655440581
 ref_8.student_id)) 
            and ((subq_2.c1 LIKE
-- 1285461672
 subq_1.c3) 
              and (subq_2.c3 =
-- 1414242453
 subq_1.c2))))
  where (subq_2.c2 <=
-- 1022185703
 subq_2.c2) 
    or (EXISTS (
      select  
          ref_10.student_id2 as c0, 
          subq_1.c0 as c1, 
          ref_10.student_id as c2, 
          ref_9.student_id2 as c3, 
          subq_2.c1 as c4, 
          ref_9.student_id as c5, 
          ref_9.student_id2 as c6, 
          subq_2.c0 as c7
        from 
          students as ref_9
            left join students as ref_10
            on (subq_2.c2 is NULL)
        where subq_2.c3 <>
-- 1214259954
 subq_1.c2)))
select  
    subq_3.c0 as c0, 
    subq_3.c1 as c1
  from 
    (select  
          ref_13.student_id2 as c0, 
          ref_13.student_id2 as c1
        from 
          students as ref_11
              inner join jennifer_0 as ref_12
                inner join students as ref_13
                on (ref_13.student_id <>
-- 1214259954
 ref_12.c1)
              on (ref_13.student_id >=
-- 113734352
 ref_12.c2)
            inner join students as ref_14
              right join jennifer_0 as ref_15
              on (ref_15.c2 >
-- 387485478
 ref_14.student_id)
            on ((select student_id from students)
                   MOD
-- 1914603038
 ref_15.c0)
        where ref_15.c1 MOD
-- 1914603038
 ref_12.c0) as subq_3
  where (ABS
-- 1375230326
(
        cast(cast(null as DOUBLE) as DOUBLE)) !=
-- 1655440581
 (select student_id from students)
        ) 
    or ((select student_id from students)
         >
-- 387485478
 case when (subq_3.c1 is NULL) 
          and ((select student_id from students)
               >
-- 387485478
 cast(null as DOUBLE)) then cast(null as DOUBLE) else cast(null as DOUBLE) end
        )
