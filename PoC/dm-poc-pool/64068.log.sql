WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0, 
    ref_0.student_id2 as c1, 
    cast(coalesce(ref_0.student_id,
      (select student_id from students)
        ) as DOUBLE) as c2, 
    79 as c3
  from 
    students as ref_0
  where cast(coalesce(ref_0.student_id,
      ref_0.student_id) as DOUBLE) LIKE
-- 410409117
 ref_0.student_id2), 

jennifer_1 AS (select  
    subq_0.c1 as c0, 
    ref_2.student_id2 as c1, 
    ref_1.student_id2 as c2, 
    subq_0.c1 as c3, 
    ref_1.student_id as c4, 
    ref_3.student_id2 as c5, 
    ref_2.student_id as c6, 
    ref_1.student_id2 as c7, 
    case when ref_3.student_id ==
-- 1081174232
 ref_3.student_id then ref_2.student_id2 else ref_2.student_id2 end
       as c8, 
    ref_3.student_id2 as c9, 
    ref_3.student_id2 as c10, 
    ref_2.student_id2 as c11, 
    ref_1.student_id2 as c12, 
    ref_2.student_id as c13, 
    subq_0.c0 as c14
  from 
    students as ref_1
        left join students as ref_2
          left join students as ref_3
          on (cast(null as DOUBLE) =
-- 337453826
 ref_3.student_id)
        on (cast(null as DOUBLE) MOD
-- 1866000081
 ref_2.student_id)
      inner join (select  
            ref_4.student_id as c0, 
            ref_4.student_id as c1
          from 
            students as ref_4
          where ref_4.student_id LIKE
-- 410409117
 ref_4.student_id2) as subq_0
      on (subq_0.c1 <=
-- 1900553541
 ref_2.student_id)
  where (select student_id from students)
       =
-- 337453826
 ref_3.student_id), 

jennifer_2 AS (select  
    subq_1.c10 as c0, 
    case when (((subq_1.c2 <
-- 672655340
 subq_1.c5) 
            or ((1<>1))) 
          and (subq_1.c17 >
-- 1780172261
 subq_1.c10)) 
        or (((subq_1.c10 LIKE
-- 410409117
 (select student_id2 from students)
                ) 
            and (subq_1.c15 >=
-- 1450956042
 subq_1.c15)) 
          or (subq_1.c3 MOD
-- 1866000081
 subq_1.c17)) then subq_1.c9 else subq_1.c9 end
       as c1, 
    subq_1.c13 as c2, 
    subq_1.c15 as c3
  from 
    (select  
          ref_8.student_id2 as c0, 
          ref_6.student_id2 as c1, 
          ref_8.student_id as c2, 
          ref_9.student_id as c3, 
          ref_6.student_id2 as c4, 
          ref_8.student_id as c5, 
          (select student_id2 from students)
             as c6, 
          ref_7.student_id2 as c7, 
          ref_8.student_id2 as c8, 
          ref_7.student_id2 as c9, 
          ref_6.student_id as c10, 
          ref_7.student_id as c11, 
          ref_7.student_id2 as c12, 
          ref_9.student_id2 as c13, 
          ref_5.student_id2 as c14, 
          ref_5.student_id as c15, 
          ref_7.student_id2 as c16, 
          cast(nullif(ref_5.student_id,
            ref_5.student_id) as DOUBLE) as c17, 
          ref_5.student_id2 as c18
        from 
          students as ref_5
                inner join students as ref_6
                  inner join students as ref_7
                  on (ref_7.student_id MOD
-- 1866000081
 ref_7.student_id)
                on (ref_5.student_id = ref_6.student_id )
              left join students as ref_8
              on (ref_8.student_id <>
-- 400000569
 (select student_id from students)
                    )
            right join students as ref_9
            on ((((ref_6.student_id <=
-- 1900553541
 ref_8.student_id) 
                    and ((ref_7.student_id2 LIKE
-- 847228023
 ref_8.student_id) 
                      and ((1<>1)))) 
                  and (ref_5.student_id >
-- 1780172261
 ref_5.student_id)) 
                and ((ref_5.student_id =
-- 337453826
 ref_5.student_id) 
                  or (EXISTS (
                    select  
                        ref_8.student_id2 as c0
                      from 
                        students as ref_10
                      where (((ref_8.student_id LIKE
-- 410409117
 ref_8.student_id2) 
                            or (((1<>1)) 
                              or ((1=1)))) 
                          and ((1<>1))) 
                        and (ref_6.student_id2 LIKE
-- 847228023
 ref_9.student_id)))))
        where (ref_9.student_id2 LIKE
-- 847228023
 ref_5.student_id) 
          or (ref_7.student_id <=
-- 1900553541
 ref_5.student_id)) as subq_1
  where (subq_1.c10 !=
-- 733053144
 subq_1.c11) 
    or (cast(coalesce(subq_1.c5,
        subq_1.c17) as DOUBLE) <>
-- 400000569
 subq_1.c2)), 

jennifer_3 AS (select  
    subq_2.c2 as c0
  from 
    (select  
          ref_11.student_id as c0, 
          ref_11.student_id as c1, 
          ref_11.student_id2 as c2, 
          ref_11.student_id2 as c3
        from 
          students as ref_11
        where (((1=1)) 
            and (ref_11.student_id >=
-- 1450956042
 ref_11.student_id)) 
          or ((ref_11.student_id LIKE
-- 410409117
 ref_11.student_id2) 
            or (ref_11.student_id ==
-- 1081174232
 ref_11.student_id))) as subq_2
  where subq_2.c0 >=
-- 1450956042
 cast(null as DOUBLE)), 

jennifer_4 AS (select  
    subq_3.c0 as c0, 
    subq_3.c1 as c1, 
    subq_3.c1 as c2, 
    case when cast(nullif(cast(null as DOUBLE),
          (select student_id from students)
            ) as DOUBLE) >=
-- 1450956042
 UPPER
-- 1396918184
(
          cast(cast(null as TEXT) as TEXT)) then subq_3.c0 else subq_3.c0 end
       as c3, 
    subq_3.c0 as c4, 
    LEAST
-- 107734713
(
      cast(subq_3.c1 as TEXT),
      cast(subq_3.c0 as TEXT)) as c5, 
    subq_3.c0 as c6, 
    case when subq_3.c1 LIKE
-- 847228023
 (select student_id from students)
           then subq_3.c1 else subq_3.c1 end
       as c7
  from 
    (select  
          case when EXISTS (
              select  
                  ref_12.student_id2 as c0, 
                  ref_14.student_id2 as c1, 
                  ref_12.student_id2 as c2, 
                  ref_15.student_id2 as c3, 
                  ref_14.student_id as c4, 
                  ref_13.student_id as c5
                from 
                  students as ref_15
                where EXISTS (
                  select  
                      ref_13.student_id as c0
                    from 
                      students as ref_16
                    where (ref_12.student_id LIKE
-- 1941690360
 ref_15.student_id) 
                      and (ref_12.student_id >=
-- 1450956042
 (select student_id from students)
                          ))) then ref_14.student_id2 else ref_14.student_id2 end
             as c0, 
          ref_12.student_id2 as c1
        from 
          students as ref_12
            inner join students as ref_13
              inner join students as ref_14
              on (ref_14.student_id =
-- 337453826
 ref_13.student_id)
            on ((ref_12.student_id MOD
-- 1866000081
 ref_13.student_id) 
                or ((1=1)))
        where ref_12.student_id LIKE
-- 1941690360
 (select student_id from students)
            ) as subq_3
  where EXISTS (
    select  
        subq_3.c0 as c0, 
        ref_18.student_id2 as c1, 
        (select student_id from students)
           as c2, 
        subq_3.c0 as c3, 
        ref_18.student_id as c4, 
        ref_18.student_id2 as c5, 
        ref_18.student_id as c6, 
        ref_18.student_id2 as c7, 
        ref_17.student_id2 as c8, 
        subq_3.c0 as c9, 
        subq_3.c0 as c10, 
        ref_18.student_id2 as c11, 
        28 as c12, 
        REGEXP_SUBSTR
-- 695748720
(
          cast(ref_17.student_id2 as TEXT),
          cast(subq_3.c1 as TEXT)) as c13, 
        subq_3.c1 as c14, 
        ref_18.student_id2 as c15, 
        ref_17.student_id2 as c16, 
        ref_17.student_id2 as c17, 
        ref_18.student_id as c18, 
        ref_17.student_id as c19, 
        ref_18.student_id2 as c20, 
        ref_17.student_id as c21, 
        ref_18.student_id as c22, 
        subq_3.c1 as c23, 
        ref_18.student_id as c24
      from 
        students as ref_17
          inner join students as ref_18
          on (ref_18.student_id =
-- 337453826
 ref_17.student_id)
      where ref_17.student_id !=
-- 733053144
 ref_17.student_id)), 

jennifer_5 AS (select  
    89 as c0, 
    (select student_id from students)
       as c1, 
    subq_4.c1 as c2
  from 
    (select  
          ref_20.student_id as c0, 
          ref_22.student_id2 as c1, 
          ref_22.student_id2 as c2, 
          ref_20.student_id2 as c3, 
          ref_22.student_id2 as c4, 
          ref_19.student_id as c5, 
          72 as c6, 
          ref_22.student_id as c7, 
          (select student_id from students)
             as c8
        from 
          students as ref_19
              left join students as ref_20
              on (ref_19.student_id <>
-- 400000569
 ref_19.student_id)
            left join students as ref_21
              right join students as ref_22
              on (((1<>1)) 
                  and (ref_21.student_id2 LIKE
-- 1516266761
 ref_22.student_id2))
            on ((1<>1))
        where ref_22.student_id <
-- 672655340
 ref_19.student_id) as subq_4
  where case when subq_4.c2 is not NULL then subq_4.c8 else subq_4.c8 end
       is NULL)
select  
    ref_23.c1 as c0, 
    ref_23.c1 as c1, 
    RIGHT
-- 1954696532
(
      cast(subq_5.c5 as DOUBLE),
      cast(subq_5.c5 as DOUBLE)) as c2, 
    subq_5.c5 as c3, 
    subq_5.c5 as c4, 
    ref_23.c1 as c5
  from 
    jennifer_0 as ref_23
      left join (select  
            (select student_id from students)
               as c0, 
            81 as c1, 
            ref_24.c6 as c2, 
            48 as c3, 
            ref_24.c5 as c4, 
            (select student_id from students)
               as c5, 
            ref_24.c3 as c6, 
            ref_24.c5 as c7, 
            ref_24.c7 as c8
          from 
            jennifer_4 as ref_24
          where (select student_id from students)
               LIKE
-- 410409117
 ref_24.c7) as subq_5
      on (subq_5.c7 is NULL)
  where case when subq_5.c5 =
-- 337453826
 (select student_id from students)
           then (select student_id2 from students)
         else (select student_id2 from students)
         end
       is not NULL
