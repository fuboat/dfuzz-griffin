WITH 
jennifer_0 AS (select  
    ref_6.student_id as c0, 
    ref_4.student_id2 as c1, 
    ref_6.student_id as c2, 
    ref_6.student_id2 as c3, 
    case when ref_0.student_id >
-- 1780172261
 case when (1<>1) then ref_5.student_id else ref_5.student_id end
           then (select student_id2 from students)
         else (select student_id2 from students)
         end
       as c4, 
    ref_4.student_id as c5, 
    ref_0.student_id2 as c6, 
    ref_1.student_id2 as c7, 
    ref_2.student_id as c8, 
    ref_3.student_id2 as c9, 
    cast(coalesce((select student_id from students)
        ,
      ref_5.student_id) as DOUBLE) as c10, 
    ref_0.student_id as c11, 
    ref_5.student_id as c12, 
    ref_5.student_id as c13, 
    ref_5.student_id2 as c14, 
    ref_6.student_id2 as c15, 
    ref_5.student_id2 as c16, 
    ref_1.student_id2 as c17, 
    (select student_id from students)
       as c18, 
    ref_4.student_id as c19, 
    ref_1.student_id as c20, 
    ref_4.student_id as c21, 
    ref_4.student_id as c22, 
    ref_1.student_id as c23, 
    ref_4.student_id as c24, 
    ref_5.student_id2 as c25, 
    69 as c26
  from 
    students as ref_0
      right join students as ref_1
        right join students as ref_2
            inner join students as ref_3
              right join students as ref_4
              on (cast(null as DOUBLE) >
-- 1780172261
 (select student_id from students)
                    )
            on ((ref_2.student_id2 is NULL) 
                or ((ref_4.student_id <
-- 672655340
 ref_2.student_id) 
                  or (ref_3.student_id ==
-- 1081174232
 ref_4.student_id)))
          inner join students as ref_5
            right join students as ref_6
            on (ref_5.student_id MOD
-- 1866000081
 ref_5.student_id)
          on (ref_6.student_id !=
-- 733053144
 ref_6.student_id)
        on (ref_1.student_id = ref_6.student_id )
      on (ref_1.student_id2 is not NULL)
  where (1<>1)), 

jennifer_1 AS (select  
    subq_0.c7 as c0, 
    subq_0.c7 as c1
  from 
    (select  
          ref_7.student_id2 as c0, 
          ref_7.student_id2 as c1, 
          case when EXISTS (
              select  
                  ref_8.student_id2 as c0, 
                  ref_7.student_id2 as c1, 
                  ref_8.student_id2 as c2, 
                  ref_7.student_id as c3, 
                  ref_8.student_id2 as c4, 
                  ref_8.student_id as c5, 
                  (select student_id from students)
                     as c6, 
                  ref_8.student_id as c7, 
                  ref_8.student_id2 as c8, 
                  ref_7.student_id2 as c9, 
                  ref_8.student_id as c10, 
                  ref_8.student_id2 as c11, 
                  ref_7.student_id as c12
                from 
                  students as ref_8
                where (ref_7.student_id LIKE
-- 410409117
 ref_7.student_id2) 
                  and (((ref_7.student_id <
-- 672655340
 ref_8.student_id) 
                      and (((ref_8.student_id2 LIKE
-- 1516266761
 ref_7.student_id2) 
                          and (((cast(null as DOUBLE) >=
-- 1450956042
 ref_7.student_id) 
                              or (ref_7.student_id MOD
-- 1866000081
 ref_8.student_id)) 
                            and (ref_7.student_id =
-- 337453826
 ref_7.student_id))) 
                        and ((1=1)))) 
                    and (ref_8.student_id =
-- 337453826
 (select student_id from students)
                        ))) then ref_7.student_id else ref_7.student_id end
             as c2, 
          (select student_id2 from students)
             as c3, 
          ref_7.student_id2 as c4, 
          ref_7.student_id2 as c5, 
          ref_7.student_id as c6, 
          ref_7.student_id2 as c7
        from 
          students as ref_7
        where ref_7.student_id <
-- 672655340
 ref_7.student_id) as subq_0
  where case when subq_0.c5 is not NULL then subq_0.c2 else subq_0.c2 end
       >=
-- 1450956042
 subq_0.c2)
select  
    subq_1.c2 as c0
  from 
    (select  
          ref_12.c1 as c0, 
          ref_12.c0 as c1, 
          ref_12.c1 as c2, 
          ref_12.c0 as c3, 
          ref_12.c1 as c4, 
          ref_12.c0 as c5, 
          ref_12.c0 as c6, 
          ref_12.c0 as c7, 
          ref_10.c1 as c8, 
          ref_9.c1 as c9, 
          ref_12.c1 as c10, 
          ref_10.c1 as c11, 
          ref_10.c0 as c12
        from 
          jennifer_1 as ref_9
              left join jennifer_1 as ref_10
              on (((select student_id from students)
                       LIKE
-- 410409117
 ref_9.c1) 
                  or (EXISTS (
                    select  
                        (select student_id2 from students)
                           as c0, 
                        ref_10.c1 as c1
                      from 
                        students as ref_11
                      where ref_11.student_id =
-- 337453826
 ref_11.student_id)))
            inner join jennifer_1 as ref_12
            on ((select student_id from students)
                   <>
-- 400000569
 (select student_id from students)
                  )
        where (((1<>1)) 
            or (ref_12.c0 is NULL)) 
          or (cast(null as DOUBLE) >
-- 1780172261
 cast(null as DOUBLE))) as subq_1
  where (1=1)
