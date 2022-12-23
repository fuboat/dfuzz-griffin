WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0, 
    ref_0.student_id2 as c1
  from 
    students as ref_0
  where EXISTS (
    select  
        ref_0.student_id as c0
      from 
        students as ref_1
              right join students as ref_2
              on (EXISTS (
                  select  
                      ref_0.student_id as c0
                    from 
                      students as ref_3
                    where ref_2.student_id <=
-- 102524643
 ref_1.student_id))
            left join students as ref_4
            on (ref_4.student_id LIKE
-- 1623804486
 ref_0.student_id2)
          inner join students as ref_5
            inner join students as ref_6
            on (ref_5.student_id <>
-- 1764892438
 ref_0.student_id)
          on ((1=1))
      where ref_6.student_id2 is not NULL)), 

jennifer_1 AS (select  
    subq_0.c1 as c0, 
    20 as c1, 
    case when subq_0.c1 LIKE
-- 2131058752
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
       as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c1 as c5, 
    SUBSTR
-- 531900034
(
      cast(subq_0.c1 as TEXT)) as c6
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_7.student_id2 as c0, 
                    ref_7.student_id as c1, 
                    (select student_id2 from students)
                       as c2, 
                    ref_7.student_id2 as c3, 
                    ref_8.student_id as c4, 
                    (select student_id from students)
                       as c5, 
                    ref_8.student_id2 as c6, 
                    64 as c7, 
                    ref_8.student_id as c8, 
                    ref_8.student_id as c9, 
                    ref_7.student_id as c10
                  from 
                    students as ref_8
                  where (((ref_7.student_id LIKE
-- 2145854098
 ref_8.student_id) 
                        and (((select student_id from students)
                               >=
-- 707184680
 ref_8.student_id) 
                          or ((1<>1)))) 
                      or (EXISTS (
                        select  
                            ref_9.student_id2 as c0, 
                            ref_7.student_id as c1
                          from 
                            students as ref_9
                          where ref_8.student_id ==
-- 1031207394
 ref_9.student_id))) 
                    and (((1<>1)) 
                      or ((ref_7.student_id is not NULL) 
                        or ((select student_id from students)
                             LIKE
-- 1623804486
 ref_7.student_id2))))) 
              or ((1<>1)) then ref_7.student_id else ref_7.student_id end
             as c0, 
          ref_7.student_id2 as c1
        from 
          students as ref_7
        where (ref_7.student_id =
-- 764851988
 ref_7.student_id) 
          or (ref_7.student_id2 LIKE
-- 2131058752
 ref_7.student_id2)) as subq_0
  where (subq_0.c0 >
-- 306851320
 cast(nullif(subq_0.c0,
        subq_0.c0) as DOUBLE)) 
    or (subq_0.c0 ==
-- 1031207394
 subq_0.c0)), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    32 as c2, 
    subq_1.c1 as c3, 
    subq_1.c5 as c4, 
    subq_1.c0 as c5
  from 
    (select  
          ref_10.student_id as c0, 
          ref_10.student_id2 as c1, 
          ref_10.student_id2 as c2, 
          ref_10.student_id as c3, 
          ref_10.student_id2 as c4, 
          ref_10.student_id2 as c5, 
          ref_10.student_id as c6
        from 
          students as ref_10
        where ref_10.student_id2 is NULL) as subq_1
  where subq_1.c0 LIKE
-- 1623804486
 subq_1.c1), 

jennifer_3 AS (select  
    subq_2.c2 as c0, 
    subq_2.c3 as c1, 
    subq_2.c3 as c2, 
    subq_2.c1 as c3, 
    subq_2.c2 as c4
  from 
    (select  
          cast(coalesce(ref_12.student_id2,
            ref_11.student_id2) as TEXT) as c0, 
          ref_12.student_id2 as c1, 
          ref_11.student_id2 as c2, 
          ref_12.student_id2 as c3
        from 
          students as ref_11
            inner join students as ref_12
            on ((((1<>1)) 
                  and ((1=1))) 
                and (ref_12.student_id is NULL))
        where ref_11.student_id2 is not NULL) as subq_2
  where (1<>1)), 

jennifer_4 AS (select  
    subq_3.c2 as c0, 
    subq_3.c2 as c1
  from 
    (select  
          ref_13.student_id as c0, 
          ref_13.student_id2 as c1, 
          ref_13.student_id2 as c2
        from 
          students as ref_13
        where ref_13.student_id is not NULL) as subq_3
  where subq_3.c2 is NULL), 

jennifer_5 AS (select  
    subq_4.c0 as c0
  from 
    (select  
            ref_14.student_id2 as c0, 
            ref_14.student_id as c1
          from 
            students as ref_14
          where ref_14.student_id LIKE
-- 1623804486
 cast(null as TEXT)) as subq_4
      right join students as ref_15
        right join students as ref_16
        on (ref_16.student_id =
-- 764851988
 cast(null as DOUBLE))
      on (ref_15.student_id LIKE
-- 1623804486
 ref_16.student_id2)
  where cast(null as DOUBLE) !=
-- 464837581
 ref_16.student_id), 

jennifer_6 AS (select  
    ref_17.student_id2 as c0, 
    ref_17.student_id as c1, 
    ref_17.student_id as c2, 
    case when (1<>1) then (select student_id2 from students)
         else (select student_id2 from students)
         end
       as c3
  from 
    students as ref_17
  where (((ref_17.student_id MOD
-- 493886463
 ref_17.student_id) 
        and (((1=1)) 
          and (ref_17.student_id2 is not NULL))) 
      and (ref_17.student_id !=
-- 464837581
 ref_17.student_id)) 
    and (ref_17.student_id <=
-- 102524643
 ref_17.student_id))
select  
    subq_7.c11 as c0, 
    ref_22.c0 as c1, 
    (select student_id2 from students)
       as c2, 
    (select student_id from students)
       as c3, 
    95 as c4, 
    subq_7.c2 as c5, 
    cast(coalesce(subq_6.c5,
      subq_7.c3) as TEXT) as c6, 
    subq_5.c6 as c7
  from 
    (select  
              ref_18.c0 as c0, 
              ref_19.c1 as c1, 
              ref_20.c5 as c2, 
              ref_20.c2 as c3, 
              ref_19.c1 as c4, 
              ref_19.c3 as c5, 
              ref_18.c0 as c6
            from 
              jennifer_3 as ref_18
                right join jennifer_6 as ref_19
                  left join jennifer_2 as ref_20
                  on ((select student_id from students)
                         LIKE
-- 2145854098
 ref_20.c0)
                on (ref_18.c3 LIKE
-- 2131058752
 ref_18.c2)
            where EXISTS (
              select  
                  ref_21.c0 as c0, 
                  ref_18.c1 as c1, 
                  ref_19.c0 as c2, 
                  60 as c3, 
                  (select student_id2 from students)
                     as c4, 
                  ref_20.c5 as c5, 
                  ref_18.c0 as c6, 
                  ref_19.c1 as c7, 
                  ref_18.c1 as c8
                from 
                  jennifer_0 as ref_21
                where ref_19.c1 <=
-- 102524643
 ref_20.c5)) as subq_5
        right join jennifer_5 as ref_22
          left join (select  
                ref_23.c6 as c0, 
                ref_23.c1 as c1, 
                ref_23.c5 as c2, 
                ref_23.c4 as c3, 
                ref_23.c3 as c4, 
                ref_23.c5 as c5, 
                ref_23.c0 as c6, 
                ref_23.c5 as c7, 
                ref_23.c1 as c8
              from 
                jennifer_1 as ref_23
              where (1<>1)) as subq_6
          on (subq_6.c4 <>
-- 1764892438
 subq_6.c3)
        on (subq_5.c2 >=
-- 707184680
 subq_5.c2)
      inner join (select  
            ref_24.c0 as c0, 
            ref_24.c1 as c1, 
            ref_24.c1 as c2, 
            ref_24.c0 as c3, 
            ref_24.c1 as c4, 
            ref_24.c0 as c5, 
            61 as c6, 
            ref_24.c1 as c7, 
            ref_24.c1 as c8, 
            ref_24.c0 as c9, 
            ref_24.c0 as c10, 
            ref_24.c1 as c11, 
            ref_24.c1 as c12
          from 
            jennifer_4 as ref_24
          where cast(null as DOUBLE) >=
-- 707184680
 cast(null as DOUBLE)) as subq_7
      on (subq_5.c2 LIKE
-- 2145854098
 subq_6.c4)
  where cast(null as DOUBLE) =
-- 764851988
 cast(null as DOUBLE)
