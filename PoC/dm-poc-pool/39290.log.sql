WITH 
jennifer_0 AS (select  
    case when subq_0.c1 is not NULL then subq_0.c0 else subq_0.c0 end
       as c0, 
    subq_0.c2 as c1
  from 
    (select  
          ref_1.student_id as c0, 
          ref_5.student_id as c1, 
          ref_5.student_id2 as c2, 
          ref_1.student_id2 as c3, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_3.student_id2 as c1
                from 
                  students as ref_6
                where ref_0.student_id LIKE
-- 437613210
 ref_5.student_id2) then 88 else 88 end
             as c4, 
          ref_4.student_id as c5
        from 
          students as ref_0
                  left join students as ref_1
                  on (ref_0.student_id = ref_1.student_id )
                left join students as ref_2
                  right join students as ref_3
                  on (ref_3.student_id MOD
-- 1914603038
 ref_2.student_id)
                on ((1=1))
              left join students as ref_4
              on (ref_3.student_id = ref_4.student_id )
            left join students as ref_5
            on (ref_1.student_id MOD
-- 1914603038
 ref_2.student_id)
        where (ref_0.student_id ==
-- 1570635726
 ref_0.student_id) 
          or (ref_1.student_id is not NULL)) as subq_0
  where EXISTS (
    select  
        case when subq_0.c0 >
-- 387485478
 (select student_id from students)
               then ref_8.student_id2 else ref_8.student_id2 end
           as c0, 
        64 as c1, 
        subq_0.c5 as c2, 
        ref_8.student_id2 as c3, 
        subq_0.c4 as c4, 
        REGEXP_LIKE
-- 1299145549
(
          cast(ref_8.student_id as DOUBLE),
          cast(subq_0.c1 as DOUBLE)) as c5, 
        ref_7.student_id as c6, 
        SUBSTRING
-- 1983337213
(
          cast(subq_0.c1 as DOUBLE),
          cast(ref_7.student_id as DOUBLE)) as c7, 
        cast(coalesce(ref_8.student_id,
          cast(null as DOUBLE)) as DOUBLE) as c8, 
        CONCAT
-- 991775226
(
          cast(subq_0.c1 as DOUBLE),
          cast(ref_7.student_id2 as TEXT)) as c9, 
        subq_0.c4 as c10, 
        ref_8.student_id as c11, 
        subq_0.c5 as c12, 
        ref_7.student_id as c13
      from 
        students as ref_7
          right join students as ref_8
          on (subq_0.c1 is NULL)
      where subq_0.c0 >
-- 387485478
 subq_0.c0)), 

jennifer_1 AS (select  
    ref_9.student_id as c0, 
    ref_9.student_id as c1, 
    cast(nullif(ref_9.student_id,
      ref_9.student_id) as DOUBLE) as c2, 
    cast(coalesce(ref_9.student_id2,
      ref_9.student_id2) as TEXT) as c3
  from 
    students as ref_9
  where cast(null as DOUBLE) <=
-- 1022185703
 ref_9.student_id), 

jennifer_2 AS (select  
    case when ref_12.student_id <
-- 1814414250
 ref_15.student_id then ref_19.student_id else ref_19.student_id end
       as c0, 
    ref_15.student_id as c1, 
    41 as c2, 
    ref_15.student_id2 as c3, 
    ref_12.student_id2 as c4, 
    ref_14.student_id as c5
  from 
    (select  
            ref_10.student_id2 as c0, 
            ref_10.student_id as c1, 
            ref_11.student_id2 as c2
          from 
            students as ref_10
              inner join students as ref_11
              on ((1=1))
          where ref_10.student_id <
-- 1814414250
 ref_10.student_id) as subq_1
      left join students as ref_12
          left join students as ref_13
            left join students as ref_14
                inner join students as ref_15
                  left join students as ref_16
                  on ((select student_id from students)
                         >=
-- 113734352
 ref_16.student_id)
                on ((ref_14.student_id is not NULL) 
                    and ((ref_14.student_id LIKE
-- 437613210
 ref_16.student_id2) 
                      or ((select student_id from students)
                           <=
-- 1022185703
 ref_14.student_id)))
              right join students as ref_17
              on ((ref_14.student_id >
-- 387485478
 ref_14.student_id) 
                  or ((ref_16.student_id LIKE
-- 1895861096
 ref_16.student_id) 
                    or ((1<>1))))
            on (ref_14.student_id <>
-- 1214259954
 ref_15.student_id)
          on (ref_15.student_id <=
-- 1022185703
 ref_13.student_id)
        inner join students as ref_18
          right join students as ref_19
            inner join students as ref_20
            on (ref_20.student_id >=
-- 113734352
 ref_20.student_id)
          on ((select student_id from students)
                 <>
-- 1214259954
 ref_19.student_id)
        on (((1<>1)) 
            and ((select student_id from students)
                 MOD
-- 1914603038
 ref_18.student_id))
      on (ref_16.student_id2 is NULL)
  where ref_12.student_id2 LIKE
-- 1285461672
 ref_14.student_id2), 

jennifer_3 AS (select  
    case when ref_21.student_id >=
-- 113734352
 ref_21.student_id then ref_21.student_id else ref_21.student_id end
       as c0, 
    case when ref_21.student_id >
-- 387485478
 ref_21.student_id then ref_21.student_id2 else ref_21.student_id2 end
       as c1, 
    ref_21.student_id2 as c2, 
    ref_21.student_id as c3, 
    70 as c4, 
    ref_21.student_id2 as c5
  from 
    students as ref_21
  where (ref_21.student_id LIKE
-- 1895861096
 ref_21.student_id) 
    and (ref_21.student_id !=
-- 1655440581
 ref_21.student_id)), 

jennifer_4 AS (select  
    ref_25.student_id as c0, 
    ref_27.student_id2 as c1, 
    ref_27.student_id2 as c2
  from 
    students as ref_22
        left join students as ref_23
          left join students as ref_24
              right join students as ref_25
              on (ref_25.student_id2 is not NULL)
            right join students as ref_26
              inner join students as ref_27
              on ((EXISTS (
                    select  
                        ref_26.student_id2 as c0, 
                        ref_26.student_id as c1, 
                        ref_28.student_id as c2, 
                        ref_28.student_id as c3, 
                        ref_28.student_id2 as c4, 
                        ref_28.student_id2 as c5, 
                        71 as c6, 
                        (select student_id from students)
                           as c7, 
                        (select student_id2 from students)
                           as c8, 
                        ref_27.student_id as c9
                      from 
                        students as ref_28
                      where ref_27.student_id2 is NULL)) 
                  or (ref_27.student_id is not NULL))
            on ((1<>1))
          on ((ref_24.student_id is NULL) 
              and (EXISTS (
                select  
                    ref_25.student_id as c0, 
                    42 as c1, 
                    ref_24.student_id2 as c2
                  from 
                    students as ref_29
                  where ref_27.student_id2 LIKE
-- 1285461672
 ref_24.student_id2)))
        on (ref_22.student_id >=
-- 113734352
 ref_26.student_id)
      inner join students as ref_30
      on (ref_23.student_id2 is NULL)
  where ((ref_25.student_id >=
-- 113734352
 case when ref_23.student_id <=
-- 1022185703
 ref_24.student_id then ref_22.student_id else ref_22.student_id end
          ) 
      and ((ref_25.student_id LIKE
-- 1895861096
 ref_24.student_id) 
        and (ref_26.student_id LIKE
-- 437613210
 ref_25.student_id2))) 
    or ((ref_22.student_id ==
-- 1570635726
 (select student_id from students)
          ) 
      or (ref_26.student_id LIKE
-- 437613210
 cast(null as TEXT)))), 

jennifer_5 AS (select  
    subq_2.c1 as c0, 
    subq_2.c0 as c1, 
    subq_2.c1 as c2
  from 
    (select  
          ref_33.student_id as c0, 
          ref_31.student_id as c1
        from 
          students as ref_31
              right join students as ref_32
              on (ref_31.student_id LIKE
-- 1895861096
 ref_32.student_id)
            left join students as ref_33
            on ((select student_id from students)
                   =
-- 1414242453
 ref_31.student_id)
        where ref_33.student_id <
-- 1814414250
 ref_32.student_id) as subq_2
  where subq_2.c1 LIKE
-- 1895861096
 cast(null as DOUBLE)), 

jennifer_6 AS (select  
    subq_3.c5 as c0, 
    subq_3.c12 as c1, 
    subq_3.c8 as c2
  from 
    (select  
          ref_34.student_id2 as c0, 
          ref_34.student_id as c1, 
          ref_34.student_id as c2, 
          ref_34.student_id as c3, 
          ref_34.student_id as c4, 
          ref_34.student_id as c5, 
          ref_34.student_id2 as c6, 
          (select student_id from students)
             as c7, 
          ref_34.student_id as c8, 
          ref_34.student_id as c9, 
          (select student_id from students)
             as c10, 
          ref_34.student_id2 as c11, 
          ref_34.student_id as c12
        from 
          students as ref_34
        where ref_34.student_id MOD
-- 1914603038
 ref_34.student_id) as subq_3
  where subq_3.c6 is NULL), 

jennifer_7 AS (select  
    subq_4.c3 as c0, 
    DIFFERENCE
-- 432355860
(
      cast(subq_4.c1 as DOUBLE),
      cast(cast(null as TEXT) as TEXT)) as c1, 
    (select student_id from students)
       as c2, 
    subq_4.c4 as c3
  from 
    (select  
          ref_35.student_id2 as c0, 
          case when ref_35.student_id2 is NULL then ref_35.student_id else ref_35.student_id end
             as c1, 
          ref_35.student_id as c2, 
          82 as c3, 
          (select student_id2 from students)
             as c4
        from 
          students as ref_35
        where ref_35.student_id2 is not NULL) as subq_4
  where (1<>1))
select  
    (select student_id2 from students)
       as c0, 
    subq_5.c0 as c1, 
    subq_5.c0 as c2
  from 
    (select  
          ref_37.c0 as c0
        from 
          jennifer_5 as ref_36
            inner join jennifer_0 as ref_37
            on (ref_36.c1 = ref_37.c0 )
        where (ref_37.c0 ==
-- 1570635726
 ref_37.c0) 
          and ((ref_37.c0 MOD
-- 1914603038
 ref_36.c0) 
            and (ref_37.c0 !=
-- 1655440581
 cast(null as DOUBLE)))) as subq_5
  where subq_5.c0 <=
-- 1022185703
 subq_5.c0
