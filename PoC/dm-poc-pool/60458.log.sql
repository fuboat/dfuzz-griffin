WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    ref_0.student_id2 as c1, 
    ref_1.student_id2 as c2, 
    ref_0.student_id2 as c3, 
    ref_0.student_id as c4, 
    ref_0.student_id2 as c5, 
    ref_1.student_id2 as c6, 
    ref_0.student_id2 as c7, 
    cast(nullif(ref_0.student_id,
      subq_0.c1) as DOUBLE) as c8, 
    ref_0.student_id as c9, 
    ref_0.student_id2 as c10, 
    case when subq_0.c0 MOD
-- 1866000081
 subq_0.c1 then ref_1.student_id else ref_1.student_id end
       as c11, 
    subq_0.c2 as c12, 
    ref_0.student_id2 as c13, 
    ref_1.student_id as c14, 
    case when (1=1) then subq_0.c0 else subq_0.c0 end
       as c15, 
    ref_1.student_id as c16, 
    subq_0.c1 as c17, 
    case when (subq_0.c2 LIKE
-- 847228023
 subq_0.c0) 
        and (ref_0.student_id =
-- 337453826
 subq_0.c1) then subq_0.c2 else subq_0.c2 end
       as c18
  from 
    students as ref_0
      right join students as ref_1
        inner join (select  
              (select student_id from students)
                 as c0, 
              ref_2.student_id as c1, 
              ref_2.student_id2 as c2
            from 
              students as ref_2
            where ref_2.student_id =
-- 337453826
 ref_2.student_id) as subq_0
        on (ref_1.student_id2 LIKE
-- 847228023
 subq_0.c1)
      on (ref_0.student_id LIKE
-- 410409117
 ref_0.student_id2)
  where EXISTS (
    select  
        65 as c0, 
        ref_3.student_id as c1, 
        100 as c2, 
        subq_0.c1 as c3, 
        subq_0.c1 as c4
      from 
        students as ref_3
      where ref_3.student_id LIKE
-- 1941690360
 ref_3.student_id)), 

jennifer_1 AS (select  
    (select student_id from students)
       as c0, 
    subq_1.c1 as c1, 
    subq_1.c4 as c2
  from 
    (select  
          ref_4.student_id as c0, 
          ref_4.student_id as c1, 
          ref_4.student_id as c2, 
          case when ((EXISTS (
                  select  
                      ref_4.student_id2 as c0, 
                      ref_4.student_id as c1, 
                      ref_5.student_id as c2, 
                      ref_5.student_id2 as c3, 
                      ref_6.student_id2 as c4, 
                      ref_6.student_id2 as c5, 
                      ref_4.student_id as c6, 
                      (select student_id2 from students)
                         as c7, 
                      (select student_id from students)
                         as c8, 
                      ref_5.student_id as c9, 
                      ref_4.student_id as c10, 
                      ref_5.student_id as c11, 
                      ref_4.student_id2 as c12, 
                      ref_5.student_id as c13, 
                      ref_6.student_id2 as c14, 
                      (select student_id2 from students)
                         as c15
                    from 
                      students as ref_6
                    where ref_5.student_id2 is NULL)) 
                and (ref_4.student_id <
-- 672655340
 ref_5.student_id)) 
              and (EXISTS (
                select  
                    ref_5.student_id as c0, 
                    ref_5.student_id as c1
                  from 
                    students as ref_7
                  where (ref_7.student_id2 LIKE
-- 847228023
 ref_4.student_id) 
                    and (ref_5.student_id2 LIKE
-- 847228023
 ref_5.student_id))) then ref_5.student_id else ref_5.student_id end
             as c3, 
          ref_5.student_id as c4, 
          ref_5.student_id2 as c5, 
          ref_5.student_id as c6
        from 
          students as ref_4
            left join students as ref_5
            on (ref_4.student_id <
-- 672655340
 (select student_id from students)
                  )
        where ref_5.student_id2 is not NULL) as subq_1
  where (subq_1.c6 !=
-- 733053144
 case when subq_1.c6 =
-- 337453826
 subq_1.c3 then subq_1.c3 else subq_1.c3 end
        ) 
    or (subq_1.c2 LIKE
-- 410409117
 cast(null as TEXT)))
select  
    subq_2.c1 as c0, 
    (select student_id from students)
       as c1, 
    subq_2.c0 as c2, 
    subq_2.c0 as c3, 
    subq_2.c0 as c4, 
    subq_2.c0 as c5
  from 
    (select  
          ref_8.student_id as c0, 
          ref_8.student_id as c1
        from 
          students as ref_8
        where (select student_id from students)
             >=
-- 1450956042
 ref_8.student_id) as subq_2
  where EXISTS (
    select  
        ref_9.c2 as c0, 
        subq_2.c0 as c1, 
        ref_9.c1 as c2, 
        ref_9.c0 as c3, 
        ref_9.c0 as c4, 
        70 as c5, 
        ref_9.c1 as c6, 
        subq_2.c1 as c7, 
        ref_9.c1 as c8, 
        subq_2.c0 as c9, 
        subq_2.c0 as c10, 
        ref_9.c2 as c11, 
        (select student_id from students)
           as c12, 
        subq_2.c1 as c13, 
        subq_2.c1 as c14, 
        ref_9.c1 as c15, 
        cast(coalesce(ref_9.c1,
          subq_2.c1) as DOUBLE) as c16, 
        subq_2.c0 as c17, 
        ref_9.c0 as c18, 
        LN
-- 524305153
(
          cast(cast(null as DOUBLE) as DOUBLE)) as c19, 
        subq_2.c0 as c20, 
        subq_2.c1 as c21, 
        subq_2.c0 as c22, 
        ref_9.c2 as c23, 
        ref_9.c1 as c24, 
        ref_9.c1 as c25, 
        ref_9.c2 as c26
      from 
        jennifer_1 as ref_9
      where subq_2.c0 is not NULL)
