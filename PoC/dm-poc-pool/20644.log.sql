WITH 
jennifer_0 AS (select  
    LTRIM
-- 104665169
(
      cast(subq_0.c1 as TEXT),
      cast(subq_0.c5 as DOUBLE)) as c0, 
    subq_0.c6 as c1, 
    POSITION
-- 1705632563
(
      cast(subq_0.c5 as DOUBLE),
      cast(subq_0.c6 as TEXT)) as c2, 
    cast(nullif((select student_id from students)
        ,
      subq_0.c5) as DOUBLE) as c3, 
    subq_0.c5 as c4, 
    cast(coalesce(subq_0.c4,
      subq_0.c2) as TEXT) as c5, 
    subq_0.c4 as c6, 
    subq_0.c3 as c7, 
    subq_0.c4 as c8, 
    subq_0.c7 as c9, 
    subq_0.c5 as c10, 
    subq_0.c5 as c11, 
    LPAD
-- 81458260
(
      cast(subq_0.c7 as TEXT),
      cast(cast(null as DOUBLE) as DOUBLE)) as c12, 
    subq_0.c7 as c13
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5, 
          (select student_id2 from students)
             as c6, 
          ref_0.student_id2 as c7
        from 
          students as ref_0
        where (1<>1)) as subq_0
  where subq_0.c2 LIKE
-- 110993018
 IFNULL
-- 2049197811
(
      cast((select student_id from students)
         as DOUBLE),
      cast(subq_0.c6 as TEXT))), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    subq_1.c1 as c1
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id2 as c1, 
          23 as c2, 
          ref_1.student_id as c3
        from 
          students as ref_1
        where ref_1.student_id !=
-- 464837581
 ref_1.student_id) as subq_1
  where EXISTS (
    select  
        ref_2.student_id as c0
      from 
        students as ref_2
            inner join students as ref_3
                inner join students as ref_4
                on ((1<>1))
              inner join students as ref_5
              on (ref_4.student_id = ref_5.student_id )
            on (ref_2.student_id = ref_4.student_id )
          inner join students as ref_6
          on ((ref_4.student_id >
-- 306851320
 ref_4.student_id) 
              and (ref_4.student_id2 is not NULL))
      where ref_2.student_id2 LIKE
-- 2131058752
 ref_2.student_id2)), 

jennifer_2 AS (select  
    ref_7.student_id as c0, 
    ref_7.student_id as c1
  from 
    students as ref_7
  where ref_7.student_id <=
-- 102524643
 cast(nullif(ref_7.student_id,
      ref_7.student_id) as DOUBLE)), 

jennifer_3 AS (select  
    subq_2.c3 as c0, 
    subq_2.c1 as c1, 
    subq_2.c0 as c2, 
    subq_2.c2 as c3, 
    subq_2.c0 as c4, 
    subq_2.c1 as c5, 
    subq_2.c1 as c6, 
    subq_2.c2 as c7, 
    subq_2.c2 as c8, 
    subq_2.c2 as c9, 
    subq_2.c0 as c10, 
    subq_2.c2 as c11
  from 
    (select  
          ref_8.student_id2 as c0, 
          ref_9.student_id as c1, 
          ref_8.student_id2 as c2, 
          ref_8.student_id2 as c3
        from 
          students as ref_8
            left join students as ref_9
            on (ref_9.student_id LIKE
-- 2145854098
 ref_8.student_id)
        where ref_8.student_id LIKE
-- 2145854098
 cast(null as DOUBLE)) as subq_2
  where case when subq_2.c1 >
-- 306851320
 subq_2.c1 then subq_2.c3 else subq_2.c3 end
       LIKE
-- 110993018
 subq_2.c1), 

jennifer_4 AS (select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1
  from 
    (select  
          case when EXISTS (
              select  
                  (select student_id2 from students)
                     as c0, 
                  ref_11.student_id2 as c1, 
                  ref_10.student_id as c2, 
                  ref_10.student_id as c3, 
                  ref_11.student_id2 as c4
                from 
                  students as ref_11
                where ref_10.student_id LIKE
-- 1623804486
 ref_11.student_id2) then ref_10.student_id else ref_10.student_id end
             as c0
        from 
          students as ref_10
        where ((ref_10.student_id2 is not NULL) 
            or (ref_10.student_id >=
-- 707184680
 ref_10.student_id)) 
          and ((EXISTS (
              select  
                  ref_12.student_id2 as c0
                from 
                  students as ref_12
                where ref_12.student_id is not NULL)) 
            and (ref_10.student_id MOD
-- 493886463
 ref_10.student_id))) as subq_3
  where EXISTS (
    select  
        ref_13.student_id2 as c0, 
        subq_3.c0 as c1, 
        ref_13.student_id as c2, 
        case when ref_13.student_id <=
-- 102524643
 subq_3.c0 then subq_3.c0 else subq_3.c0 end
           as c3, 
        13 as c4, 
        subq_3.c0 as c5
      from 
        students as ref_13
      where subq_3.c0 <=
-- 102524643
 subq_3.c0)), 

jennifer_5 AS (select  
    cast(coalesce(subq_4.c0,
      subq_4.c2) as DOUBLE) as c0
  from 
    (select  
          ref_15.student_id as c0, 
          ref_15.student_id2 as c1, 
          ref_14.student_id as c2, 
          ref_15.student_id as c3, 
          ref_14.student_id2 as c4, 
          cast(coalesce(ref_15.student_id,
            (select student_id from students)
              ) as DOUBLE) as c5, 
          ref_14.student_id as c6, 
          ref_14.student_id2 as c7
        from 
          students as ref_14
            right join students as ref_15
            on (ref_15.student_id >=
-- 707184680
 ref_15.student_id)
        where ref_14.student_id2 is not NULL) as subq_4
  where ((subq_4.c5 >
-- 306851320
 (select student_id from students)
          ) 
      or (subq_4.c6 is not NULL)) 
    and (subq_4.c5 is not NULL)), 

jennifer_6 AS (select  
    ref_16.student_id as c0, 
    37 as c1, 
    ref_16.student_id2 as c2, 
    ref_16.student_id as c3, 
    ref_16.student_id2 as c4, 
    ref_16.student_id2 as c5
  from 
    students as ref_16
  where (1<>1)), 

jennifer_7 AS (select  
    (select student_id from students)
       as c0, 
    ref_30.student_id as c1, 
    LCASE
-- 253674535
(
      cast(ref_35.student_id2 as TEXT)) as c2, 
    subq_5.c3 as c3, 
    subq_5.c2 as c4, 
    ref_32.student_id2 as c5, 
    case when (ref_26.student_id2 LIKE
-- 2131058752
 ref_17.student_id2) 
        or ((ref_20.student_id <
-- 700287639
 ref_33.student_id) 
          or (ref_25.student_id LIKE
-- 2145854098
 ref_17.student_id)) then ref_24.student_id else ref_24.student_id end
       as c6, 
    ref_33.student_id2 as c7, 
    REPLACE
-- 1636750614
(
      cast(ref_23.student_id2 as TEXT),
      cast(ref_28.student_id2 as TEXT)) as c8, 
    ref_21.student_id as c9, 
    ref_30.student_id as c10
  from 
    students as ref_17
        right join students as ref_18
          inner join (select  
                ref_19.student_id as c0, 
                ref_19.student_id as c1, 
                ref_19.student_id2 as c2, 
                ref_19.student_id as c3, 
                ref_19.student_id2 as c4, 
                ref_19.student_id as c5
              from 
                students as ref_19
              where ref_19.student_id <=
-- 102524643
 ref_19.student_id) as subq_5
          on (ref_18.student_id is not NULL)
        on ((select student_id from students)
               =
-- 764851988
 subq_5.c0)
      right join students as ref_20
            right join students as ref_21
                inner join students as ref_22
                on (ref_22.student_id <=
-- 102524643
 ref_22.student_id)
              inner join students as ref_23
              on (ref_23.student_id is NULL)
            on ((1<>1))
          inner join students as ref_24
                  left join students as ref_25
                  on ((ref_25.student_id <=
-- 102524643
 ref_25.student_id) 
                      or (ref_25.student_id is NULL))
                inner join students as ref_26
                on (ref_25.student_id is not NULL)
              inner join students as ref_27
              on (ref_24.student_id = ref_27.student_id )
            right join students as ref_28
                inner join students as ref_29
                  inner join students as ref_30
                  on (EXISTS (
                      select  
                          ref_29.student_id as c0, 
                          ref_29.student_id as c1, 
                          ref_29.student_id as c2, 
                          ref_31.student_id2 as c3, 
                          ref_30.student_id2 as c4, 
                          ref_29.student_id2 as c5, 
                          ref_30.student_id as c6, 
                          ref_29.student_id as c7, 
                          ref_29.student_id2 as c8
                        from 
                          students as ref_31
                        where ref_30.student_id >=
-- 707184680
 ref_31.student_id))
                on (ref_30.student_id2 is NULL)
              inner join students as ref_32
              on (ref_30.student_id <>
-- 1764892438
 (select student_id from students)
                    )
            on (ref_30.student_id <
-- 700287639
 ref_26.student_id)
          on ((1<>1))
        inner join students as ref_33
          left join students as ref_34
            inner join students as ref_35
            on (ref_34.student_id <=
-- 102524643
 ref_34.student_id)
          on (ref_35.student_id >
-- 306851320
 (select student_id from students)
                )
        on (ref_33.student_id ==
-- 1031207394
 ref_30.student_id)
      on (ref_23.student_id >
-- 306851320
 (select student_id from students)
            )
  where 58 is NULL), 

jennifer_8 AS (select  
    ref_37.student_id as c0, 
    ref_37.student_id as c1, 
    ref_37.student_id as c2, 
    ref_37.student_id2 as c3
  from 
    students as ref_36
      right join students as ref_37
      on (ref_36.student_id = ref_37.student_id )
  where ref_36.student_id MOD
-- 493886463
 case when ref_36.student_id LIKE
-- 2145854098
 cast(null as DOUBLE) then ref_36.student_id else ref_36.student_id end
      )
select distinct 
    20 as c0
  from 
    jennifer_8 as ref_38
        right join jennifer_0 as ref_39
            right join students as ref_40
            on (ref_40.student_id2 is NULL)
          inner join jennifer_8 as ref_41
          on ((ref_40.student_id MOD
-- 493886463
 ref_41.c1) 
              or (ref_39.c12 is NULL))
        on (ref_40.student_id LIKE
-- 1623804486
 ref_39.c8)
      inner join (select  
            ref_42.c1 as c0
          from 
            jennifer_4 as ref_42
          where ref_42.c0 LIKE
-- 1623804486
 cast(null as TEXT)) as subq_6
      on (((ref_40.student_id >=
-- 707184680
 ref_41.c0) 
            or (ref_39.c11 >=
-- 707184680
 ref_39.c3)) 
          and ((subq_6.c0 <=
-- 102524643
 ref_39.c11) 
            and (ref_38.c0 is not NULL)))
  where ref_39.c4 >
-- 306851320
 cast(coalesce(ref_38.c2,
      ref_41.c0) as DOUBLE)
