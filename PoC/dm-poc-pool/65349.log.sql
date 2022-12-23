WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c2 as c1
  from 
    (select  
          ref_0.student_id2 as c0, 
          UNHEX
-- 309572886
(
            cast((select student_id from students)
               as DOUBLE)) as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id as c4, 
          case when (EXISTS (
                select  
                    ref_0.student_id as c0, 
                    ref_1.student_id2 as c1, 
                    ref_0.student_id2 as c2, 
                    ref_0.student_id2 as c3, 
                    ref_0.student_id2 as c4, 
                    ref_0.student_id as c5, 
                    ref_1.student_id as c6, 
                    ref_0.student_id2 as c7, 
                    ref_0.student_id as c8, 
                    ref_1.student_id2 as c9, 
                    (select student_id from students)
                       as c10, 
                    ref_1.student_id as c11
                  from 
                    students as ref_1
                  where ref_1.student_id LIKE
-- 1648609
 ref_1.student_id)) 
              or (ref_0.student_id ==
-- 2022337363
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c5, 
          (select student_id2 from students)
             as c6
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_2.student_id as c0, 
              ref_2.student_id2 as c1, 
              ref_2.student_id2 as c2, 
              ref_0.student_id as c3, 
              ref_2.student_id2 as c4, 
              ref_0.student_id as c5
            from 
              students as ref_2
            where ref_0.student_id <>
-- 336728279
 cast(null as DOUBLE))) as subq_0
  where ((subq_0.c5 >
-- 1281957436
 subq_0.c5) 
      and ((subq_0.c5 >
-- 1281957436
 subq_0.c5) 
        or ((((subq_0.c5 !=
-- 1591776790
 (select student_id from students)
                  ) 
              and (subq_0.c5 MOD
-- 408671759
 subq_0.c4)) 
            or (subq_0.c4 =
-- 966488613
 subq_0.c5)) 
          or (subq_0.c4 <>
-- 336728279
 subq_0.c5)))) 
    or (subq_0.c5 LIKE
-- 1712268428
 subq_0.c0))
select  
    (select student_id2 from students)
       as c0, 
    ref_9.student_id2 as c1, 
    case when subq_1.c0 is NULL then REPLICATE
-- 773748473
(
        cast(ref_9.student_id as DOUBLE),
        cast(RIGHT
-- 1689630845
(
          cast(ref_9.student_id as DOUBLE),
          cast(subq_1.c0 as DOUBLE)) as DOUBLE)) else REPLICATE
-- 773748473
(
        cast(ref_9.student_id as DOUBLE),
        cast(RIGHT
-- 1689630845
(
          cast(ref_9.student_id as DOUBLE),
          cast(subq_1.c0 as DOUBLE)) as DOUBLE)) end
       as c2, 
    subq_1.c0 as c3, 
    ref_9.student_id as c4, 
    subq_1.c0 as c5
  from 
    (select  
            ref_4.student_id as c0
          from 
            jennifer_0 as ref_3
                  right join students as ref_4
                  on (ref_4.student_id >=
-- 701807124
 ref_4.student_id)
                right join jennifer_0 as ref_5
                on (ref_3.c1 LIKE
-- 689155066
 ref_5.c1)
              inner join students as ref_6
                inner join students as ref_7
                on (ref_6.student_id ==
-- 2022337363
 ref_6.student_id)
              on (EXISTS (
                  select  
                      ref_8.student_id2 as c0, 
                      ref_5.c0 as c1, 
                      ref_8.student_id2 as c2, 
                      ref_3.c0 as c3, 
                      79 as c4, 
                      ref_3.c0 as c5, 
                      ref_4.student_id as c6, 
                      ref_8.student_id2 as c7, 
                      ref_5.c1 as c8, 
                      ref_7.student_id2 as c9, 
                      ref_4.student_id2 as c10, 
                      ref_5.c0 as c11
                    from 
                      students as ref_8
                    where ref_7.student_id2 LIKE
-- 689155066
 ref_3.c1))
          where ref_7.student_id LIKE
-- 1648609
 (select student_id from students)
              ) as subq_1
      right join students as ref_9
      on (((subq_1.c0 is not NULL) 
            and (ref_9.student_id MOD
-- 408671759
 cast(null as DOUBLE))) 
          and ((subq_1.c0 is not NULL) 
            and (subq_1.c0 MOD
-- 408671759
 ref_9.student_id)))
  where (select student_id from students)
       ==
-- 2022337363
 subq_1.c0
