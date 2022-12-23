WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c0 as c1, 
    cast(coalesce(TRIM
-- 865925742
(
        cast((select student_id from students)
           as DOUBLE)),
      subq_0.c0) as TEXT) as c2
  from 
    (select  
          ref_2.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  ref_4.student_id as c1, 
                  ref_2.student_id2 as c2, 
                  ref_2.student_id as c3
                from 
                  students as ref_5
                where ref_3.student_id2 LIKE
-- 1855426771
 ref_0.student_id) then ref_2.student_id else ref_2.student_id end
             as c1, 
          ref_0.student_id2 as c2
        from 
          students as ref_0
                  inner join students as ref_1
                  on (ref_1.student_id LIKE
-- 1427000875
 ref_1.student_id2)
                inner join students as ref_2
                on (ref_1.student_id2 is NULL)
              right join students as ref_3
              on (ref_2.student_id = ref_3.student_id )
            right join students as ref_4
            on (ref_2.student_id is not NULL)
        where ref_4.student_id <
-- 832977169
 ref_1.student_id) as subq_0
  where case when subq_0.c1 MOD
-- 273327029
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
       >=
-- 1441434348
 subq_0.c1), 

jennifer_1 AS (select  
    ref_6.student_id as c0, 
    SUBSTRING
-- 1082820025
(
      cast(ref_6.student_id2 as TEXT)) as c1, 
    (select student_id2 from students)
       as c2, 
    ref_6.student_id2 as c3, 
    ref_6.student_id2 as c4, 
    case when (1=1) then ref_6.student_id else ref_6.student_id end
       as c5, 
    ref_6.student_id2 as c6, 
    ref_6.student_id2 as c7, 
    ref_6.student_id as c8
  from 
    students as ref_6
  where ref_6.student_id !=
-- 560060086
 cast(coalesce(cast(null as DOUBLE),
      ref_6.student_id) as DOUBLE)), 

jennifer_2 AS (select  
    ref_10.student_id2 as c0, 
    ref_8.student_id as c1, 
    ref_7.student_id as c2, 
    ref_9.student_id2 as c3
  from 
    students as ref_7
        inner join students as ref_8
          left join students as ref_9
          on (((ref_8.student_id <>
-- 296058363
 (select student_id from students)
                    ) 
                and (ref_9.student_id2 is NULL)) 
              and (ref_9.student_id <
-- 832977169
 ref_9.student_id))
        on (ref_9.student_id2 is NULL)
      inner join students as ref_10
      on ((1=1))
  where cast(null as TEXT) LIKE
-- 1855426771
 ref_7.student_id), 

jennifer_3 AS (select  
    ref_12.student_id2 as c0, 
    ref_12.student_id2 as c1, 
    cast(nullif(ref_12.student_id,
      ref_17.student_id) as DOUBLE) as c2, 
    ref_11.student_id as c3, 
    ref_17.student_id2 as c4, 
    LOWER
-- 1637626427
(
      cast(ref_15.student_id as DOUBLE)) as c5, 
    (select student_id from students)
       as c6, 
    ref_11.student_id2 as c7, 
    ref_15.student_id2 as c8, 
    case when ((1=1)) 
        and (ref_16.student_id >
-- 1680069530
 ref_11.student_id) then ref_15.student_id2 else ref_15.student_id2 end
       as c9, 
    ref_15.student_id as c10, 
    ref_14.student_id2 as c11, 
    ref_12.student_id as c12, 
    ref_18.student_id as c13, 
    ref_15.student_id2 as c14, 
    ref_16.student_id2 as c15, 
    ref_15.student_id as c16, 
    ref_17.student_id as c17, 
    ref_19.student_id as c18, 
    ref_15.student_id as c19, 
    67 as c20
  from 
    students as ref_11
              inner join students as ref_12
              on (EXISTS (
                  select  
                      ref_13.student_id2 as c0, 
                      ref_11.student_id2 as c1, 
                      ref_13.student_id2 as c2, 
                      ref_13.student_id as c3, 
                      69 as c4
                    from 
                      students as ref_13
                    where ref_13.student_id >
-- 1680069530
 ref_11.student_id))
            right join students as ref_14
              left join students as ref_15
              on (((select student_id from students)
                       is NULL) 
                  or (ref_15.student_id ==
-- 1188920698
 ref_14.student_id))
            on (ref_15.student_id <=
-- 1427988561
 ref_15.student_id)
          inner join students as ref_16
          on (ref_16.student_id !=
-- 560060086
 ref_15.student_id)
        left join students as ref_17
        on (((ref_15.student_id ==
-- 1188920698
 ref_11.student_id) 
              and ((1=1))) 
            and (ref_16.student_id <
-- 832977169
 ref_15.student_id))
      left join students as ref_18
        inner join students as ref_19
        on ((ref_18.student_id =
-- 1568877670
 ref_18.student_id) 
            or (ref_19.student_id is not NULL))
      on ((ref_12.student_id <
-- 832977169
 (select student_id from students)
              ) 
          or ((((ref_18.student_id is NULL) 
                and (ref_12.student_id is NULL)) 
              or ((1=1))) 
            and ((ref_15.student_id2 is NULL) 
              and (ref_19.student_id !=
-- 560060086
 ref_18.student_id))))
  where (ref_18.student_id is NULL) 
    or (ref_16.student_id !=
-- 560060086
 ref_18.student_id))
select  
    subq_1.c1 as c0, 
    subq_1.c1 as c1, 
    subq_1.c1 as c2, 
    (select student_id from students)
       as c3, 
    (select student_id from students)
       as c4, 
    (select student_id from students)
       as c5, 
    79 as c6, 
    (select student_id from students)
       as c7, 
    subq_1.c1 as c8, 
    subq_1.c1 as c9, 
    (select student_id2 from students)
       as c10, 
    subq_1.c0 as c11, 
    REGEXP_REPLACE
-- 302041013
(
      cast(subq_1.c1 as TEXT),
      cast(subq_1.c1 as TEXT)) as c12
  from 
    (select  
          ref_22.student_id as c0, 
          ref_21.c2 as c1
        from 
          students as ref_20
                left join jennifer_0 as ref_21
                on (ref_21.c0 MOD
-- 273327029
 cast(null as DOUBLE))
              inner join students as ref_22
              on (ref_21.c0 =
-- 1568877670
 ref_22.student_id)
            inner join jennifer_0 as ref_23
            on ((((((ref_23.c0 <
-- 832977169
 ref_20.student_id) 
                        or (ref_20.student_id is NULL)) 
                      and ((1<>1))) 
                    and (ref_22.student_id <>
-- 296058363
 ref_21.c0)) 
                  and ((1=1))) 
                or (ref_20.student_id2 LIKE
-- 33957464
 ref_21.c2))
        where ref_22.student_id <=
-- 1427988561
 ref_22.student_id) as subq_1
  where subq_1.c0 >
-- 1680069530
 subq_1.c0
