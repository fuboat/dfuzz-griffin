WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c4 as c1, 
    LOG
-- 1299561763
(
      cast(subq_0.c6 as DOUBLE),
      cast(subq_0.c1 as DOUBLE)) as c2, 
    39 as c3, 
    subq_0.c2 as c4, 
    subq_0.c2 as c5
  from 
    (select  
          ref_1.student_id as c0, 
          ref_0.student_id as c1, 
          ref_1.student_id as c2, 
          (select student_id from students)
             as c3, 
          ref_0.student_id as c4, 
          ref_1.student_id as c5, 
          ref_0.student_id as c6, 
          ref_1.student_id as c7, 
          ref_1.student_id as c8
        from 
          students as ref_0
            right join students as ref_1
            on (ref_0.student_id = ref_1.student_id )
        where ref_0.student_id <>
-- 420544861
 ref_1.student_id) as subq_0
  where (((subq_0.c3 >=
-- 1612071710
 subq_0.c8) 
        and (subq_0.c3 <
-- 1675439379
 subq_0.c3)) 
      or ((EXISTS (
          select  
              subq_0.c1 as c0
            from 
              students as ref_2
            where subq_0.c5 <>
-- 420544861
 subq_0.c4)) 
        and ((1<>1)))) 
    and (((subq_0.c5 ==
-- 1791559189
 subq_0.c1) 
        and ((subq_0.c3 MOD
-- 1778818446
 cast(null as DOUBLE)) 
          or (subq_0.c3 <
-- 1675439379
 subq_0.c2))) 
      or (subq_0.c4 !=
-- 336428585
 subq_0.c8))), 

jennifer_1 AS (select  
    ref_3.student_id as c0, 
    ref_6.student_id as c1
  from 
    students as ref_3
        left join students as ref_4
        on ((ref_4.student_id <=
-- 1001271361
 ref_3.student_id) 
            or ((ref_4.student_id !=
-- 336428585
 ref_4.student_id) 
              and (EXISTS (
                select  
                    ref_5.student_id as c0, 
                    ref_5.student_id as c1, 
                    ref_3.student_id as c2, 
                    ref_4.student_id as c3, 
                    ref_4.student_id as c4, 
                    ref_3.student_id as c5, 
                    ref_3.student_id as c6, 
                    ref_5.student_id as c7, 
                    ref_4.student_id as c8, 
                    (select student_id from students)
                       as c9, 
                    (select student_id from students)
                       as c10
                  from 
                    students as ref_5
                  where ref_5.student_id !=
-- 336428585
 ref_4.student_id))))
      inner join students as ref_6
      on (ref_4.student_id = ref_6.student_id )
  where ref_3.student_id <=
-- 1001271361
 ref_4.student_id), 

jennifer_2 AS (select  
    cast(nullif(ref_7.student_id,
      ref_7.student_id) as DOUBLE) as c0, 
    78 as c1, 
    ref_7.student_id as c2, 
    REGEXP_LIKE
-- 1818868837
(
      cast(ref_7.student_id as DOUBLE),
      cast(ref_7.student_id as DOUBLE)) as c3, 
    ref_7.student_id as c4, 
    ref_7.student_id as c5
  from 
    students as ref_7
  where ref_7.student_id !=
-- 336428585
 ref_7.student_id), 

jennifer_3 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3
  from 
    (select  
          case when EXISTS (
              select  
                  ref_8.student_id as c0
                from 
                  students as ref_13
                where ref_8.student_id LIKE
-- 1851329519
 ref_8.student_id) then ref_10.student_id else ref_10.student_id end
             as c0
        from 
          students as ref_8
              inner join students as ref_9
                inner join students as ref_10
                on (ref_10.student_id <=
-- 1001271361
 ref_10.student_id)
              on ((EXISTS (
                    select  
                        ref_11.student_id as c0
                      from 
                        students as ref_11
                      where (select student_id from students)
                           !=
-- 336428585
 ref_11.student_id)) 
                  or (ref_9.student_id ==
-- 1791559189
 ref_10.student_id))
            left join students as ref_12
            on ((1=1))
        where (select student_id from students)
             !=
-- 336428585
 ref_12.student_id) as subq_1
  where (subq_1.c0 >=
-- 1612071710
 (select student_id from students)
        ) 
    and (subq_1.c0 is not NULL)), 

jennifer_4 AS (select  
    ref_17.student_id as c0
  from 
    students as ref_14
            right join students as ref_15
              inner join students as ref_16
                inner join students as ref_17
                on ((1=1))
              on (ref_15.student_id is not NULL)
            on (ref_14.student_id <=
-- 1001271361
 ref_15.student_id)
          inner join students as ref_18
            inner join students as ref_19
              inner join students as ref_20
              on (ref_19.student_id <
-- 1675439379
 ref_19.student_id)
            on ((ref_19.student_id is NULL) 
                or ((1=1)))
          on (EXISTS (
              select  
                  ref_18.student_id as c0, 
                  ref_19.student_id as c1, 
                  ref_21.student_id as c2, 
                  28 as c3, 
                  ref_20.student_id as c4, 
                  ref_19.student_id as c5
                from 
                  students as ref_21
                where (select student_id from students)
                     ==
-- 1791559189
 ref_19.student_id))
        right join (select  
              ref_22.student_id as c0, 
              (select student_id from students)
                 as c1, 
              ref_22.student_id as c2, 
              ref_22.student_id as c3, 
              (select student_id from students)
                 as c4
            from 
              students as ref_22
            where EXISTS (
              select  
                  ref_23.student_id as c0, 
                  ref_23.student_id as c1
                from 
                  students as ref_23
                where (1<>1))) as subq_2
        on (ref_14.student_id <=
-- 1001271361
 ref_16.student_id)
      inner join students as ref_24
          inner join students as ref_25
            inner join students as ref_26
            on (ref_25.student_id = ref_26.student_id )
          on (ref_25.student_id is not NULL)
        inner join students as ref_27
        on (ref_24.student_id = ref_27.student_id )
      on (ref_17.student_id !=
-- 336428585
 ref_14.student_id)
  where (ref_15.student_id !=
-- 336428585
 subq_2.c0) 
    or ((((EXISTS (
            select  
                ref_15.student_id as c0, 
                ref_17.student_id as c1, 
                ref_19.student_id as c2, 
                subq_2.c3 as c3, 
                ref_19.student_id as c4
              from 
                students as ref_28
              where ref_14.student_id =
-- 925357509
 (select student_id from students)
                  )) 
          and (ref_26.student_id >=
-- 1612071710
 subq_2.c1)) 
        or ((ref_14.student_id <>
-- 420544861
 ref_24.student_id) 
          and (ref_26.student_id LIKE
-- 1851329519
 ref_20.student_id))) 
      or (subq_2.c3 >
-- 588965557
 ref_16.student_id)))
select  
    ref_30.c3 as c0, 
    ref_29.c0 as c1, 
    ref_29.c0 as c2, 
    ref_29.c0 as c3, 
    ref_29.c0 as c4, 
    ref_29.c0 as c5, 
    ref_30.c0 as c6, 
    ref_29.c0 as c7, 
    case when ref_30.c4 is NULL then ref_29.c0 else ref_29.c0 end
       as c8, 
    ref_30.c3 as c9, 
    ref_30.c3 as c10, 
    ref_29.c0 as c11, 
    case when EXISTS (
        select  
            ref_29.c0 as c0, 
            ref_31.c1 as c1, 
            ref_29.c0 as c2, 
            ref_30.c2 as c3, 
            ref_30.c4 as c4
          from 
            jennifer_3 as ref_31
          where ref_30.c0 is NULL) then case when ref_30.c5 >
-- 588965557
 ref_29.c0 then ref_30.c1 else ref_30.c1 end
         else case when ref_30.c5 >
-- 588965557
 ref_29.c0 then ref_30.c1 else ref_30.c1 end
         end
       as c12, 
    ref_29.c0 as c13, 
    ref_30.c3 as c14, 
    ref_30.c1 as c15, 
    case when ref_30.c1 >
-- 588965557
 ref_30.c2 then GREATEST
-- 914560116
(
        cast(cast(coalesce((select student_id from students)
            ,
          (select student_id from students)
            ) as DOUBLE) as DOUBLE)) else GREATEST
-- 914560116
(
        cast(cast(coalesce((select student_id from students)
            ,
          (select student_id from students)
            ) as DOUBLE) as DOUBLE)) end
       as c16, 
    case when (1=1) then ref_29.c0 else ref_29.c0 end
       as c17
  from 
    jennifer_4 as ref_29
      right join jennifer_0 as ref_30
      on (ref_30.c4 is NULL)
  where ref_29.c0 is not NULL
