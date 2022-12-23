WITH 
jennifer_0 AS (select  
    case when subq_0.c1 <
-- 700287639
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
       as c0, 
    (select student_id2 from students)
       as c1, 
    (select student_id from students)
       as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    case when (1<>1) then (select student_id from students)
         else (select student_id from students)
         end
       as c6, 
    subq_0.c1 as c7, 
    cast(coalesce(subq_0.c0,
      subq_0.c0) as TEXT) as c8, 
    subq_0.c0 as c9, 
    subq_0.c0 as c10, 
    58 as c11
  from 
    (select  
          ref_0.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_0.student_id as c1, 
                  ref_0.student_id as c2, 
                  ref_0.student_id as c3
                from 
                  students as ref_1
                where ((select student_id from students)
                       LIKE
-- 1623804486
 ref_1.student_id2) 
                  or (ref_1.student_id LIKE
-- 2145854098
 ref_1.student_id)) then ref_0.student_id else ref_0.student_id end
             as c1
        from 
          students as ref_0
        where ref_0.student_id MOD
-- 493886463
 ref_0.student_id) as subq_0
  where (EXISTS (
      select  
          ref_2.student_id2 as c0, 
          ref_2.student_id2 as c1, 
          subq_0.c1 as c2
        from 
          students as ref_2
        where ref_2.student_id >=
-- 707184680
 ref_2.student_id)) 
    or (POSITION
-- 1899542553
(
        cast(subq_0.c1 as DOUBLE),
        cast(subq_0.c1 as DOUBLE)) LIKE
-- 2145854098
 ExtractValue
-- 578187134
(
        cast(subq_0.c0 as TEXT),
        cast(subq_0.c1 as DOUBLE)))), 

jennifer_1 AS (select  
    ref_3.student_id2 as c0, 
    ref_3.student_id as c1, 
    ref_3.student_id as c2, 
    38 as c3
  from 
    students as ref_3
  where ref_3.student_id MOD
-- 493886463
 REPLICATE
-- 553918865
(
      cast(ref_3.student_id as DOUBLE),
      cast(case when (EXISTS (
            select  
                ref_3.student_id as c0, 
                ref_4.student_id as c1, 
                ref_3.student_id as c2, 
                ref_3.student_id2 as c3, 
                ref_3.student_id2 as c4, 
                ref_4.student_id2 as c5
              from 
                students as ref_4
              where (1<>1))) 
          or (ref_3.student_id !=
-- 464837581
 ref_3.student_id) then cast(coalesce(ref_3.student_id,
          (select student_id from students)
            ) as DOUBLE) else cast(coalesce(ref_3.student_id,
          (select student_id from students)
            ) as DOUBLE) end
         as DOUBLE))), 

jennifer_2 AS (select  
    ref_11.student_id as c0, 
    ref_11.student_id2 as c1, 
    ref_10.student_id2 as c2, 
    ref_7.student_id as c3, 
    ref_11.student_id as c4, 
    ref_9.student_id2 as c5, 
    ref_5.student_id as c6, 
    ref_10.student_id2 as c7, 
    DEGREES
-- 1376941062
(
      cast(ref_9.student_id as DOUBLE)) as c8, 
    cast(coalesce(ref_11.student_id2,
      cast(null as TEXT)) as TEXT) as c9, 
    case when ref_8.student_id <=
-- 102524643
 ref_10.student_id then REVERSE
-- 421101832
(
        cast(ref_8.student_id as DOUBLE)) else REVERSE
-- 421101832
(
        cast(ref_8.student_id as DOUBLE)) end
       as c10, 
    ref_6.student_id as c11, 
    (select student_id2 from students)
       as c12
  from 
    students as ref_5
      inner join students as ref_6
          inner join students as ref_7
              inner join students as ref_8
              on ((1<>1))
            inner join students as ref_9
              right join students as ref_10
              on (ref_9.student_id = ref_10.student_id )
            on (ref_7.student_id = ref_10.student_id )
          on (ref_7.student_id MOD
-- 493886463
 ref_7.student_id)
        right join students as ref_11
        on (ref_6.student_id2 is not NULL)
      on ((select student_id from students)
             ==
-- 1031207394
 ref_7.student_id)
  where ref_9.student_id2 is NULL), 

jennifer_3 AS (select  
    ref_12.student_id as c0, 
    ref_12.student_id2 as c1, 
    ref_12.student_id as c2, 
    ref_12.student_id2 as c3
  from 
    students as ref_12
  where case when ref_12.student_id2 is not NULL then ref_12.student_id else ref_12.student_id end
       !=
-- 464837581
 ref_12.student_id), 

jennifer_4 AS (select  
    ref_14.student_id2 as c0
  from 
    students as ref_13
      left join students as ref_14
      on (ref_14.student_id2 is NULL)
  where ref_14.student_id2 is not NULL)
select  
    cast(coalesce(subq_1.c0,
      subq_1.c1) as DOUBLE) as c0, 
    subq_1.c0 as c1, 
    subq_1.c1 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    subq_1.c1 as c6, 
    subq_1.c0 as c7, 
    subq_1.c1 as c8, 
    subq_1.c1 as c9, 
    LOCATE
-- 2141153674
(
      cast(subq_1.c1 as DOUBLE),
      cast(subq_1.c1 as DOUBLE)) as c10, 
    subq_1.c0 as c11, 
    subq_1.c1 as c12, 
    subq_1.c1 as c13, 
    subq_1.c1 as c14, 
    subq_1.c1 as c15, 
    subq_1.c1 as c16, 
    (select student_id2 from students)
       as c17, 
    subq_1.c0 as c18, 
    subq_1.c1 as c19, 
    subq_1.c1 as c20
  from 
    (select  
          ref_17.student_id as c0, 
          ref_19.c2 as c1
        from 
          students as ref_15
            inner join jennifer_0 as ref_16
              inner join students as ref_17
                  left join students as ref_18
                  on (ref_17.student_id is not NULL)
                inner join jennifer_0 as ref_19
                on (ref_19.c7 ==
-- 1031207394
 ref_18.student_id)
              on ((EXISTS (
                    select  
                        90 as c0, 
                        ref_17.student_id2 as c1, 
                        ref_18.student_id as c2, 
                        ref_17.student_id2 as c3, 
                        ref_20.student_id as c4, 
                        ref_19.c10 as c5, 
                        ref_17.student_id2 as c6, 
                        ref_19.c0 as c7
                      from 
                        students as ref_20
                      where (ref_16.c5 LIKE
-- 2131058752
 ref_19.c1) 
                        or (ref_19.c7 ==
-- 1031207394
 cast(null as DOUBLE)))) 
                  and (ref_18.student_id LIKE
-- 2145854098
 ref_19.c0))
            on (ref_19.c8 is not NULL)
        where (1<>1)) as subq_1
  where subq_1.c0 is NULL
