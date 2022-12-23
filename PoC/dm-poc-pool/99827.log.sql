WITH 
jennifer_0 AS (select  
    (select student_id from students)
       as c0, 
    case when subq_0.c1 LIKE
-- 2044897763
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
       as c1, 
    subq_0.c2 as c2
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2
        from 
          students as ref_0
        where (select student_id2 from students)
             LIKE
-- 2044897763
 (select student_id2 from students)
            ) as subq_0
  where case when subq_0.c2 LIKE
-- 1102520059
 cast(nullif(case when ((cast(null as DOUBLE) >=
-- 1025202362
 cast(null as DOUBLE)) 
                or ((1<>1))) 
              and (subq_0.c1 is NULL) then cast(null as DOUBLE) else cast(null as DOUBLE) end
            ,
          cast(null as DOUBLE)) as DOUBLE) then cast(null as DOUBLE) else cast(null as DOUBLE) end
       <>
-- 719885386
 cast(null as DOUBLE)), 

jennifer_1 AS (select  
    ref_1.student_id2 as c0, 
    ref_1.student_id as c1, 
    ref_1.student_id2 as c2, 
    ref_1.student_id as c3, 
    case when ref_1.student_id ==
-- 596516649
 ref_1.student_id then ref_1.student_id else ref_1.student_id end
       as c4, 
    ref_1.student_id as c5, 
    ref_1.student_id2 as c6, 
    ref_1.student_id2 as c7
  from 
    students as ref_1
  where ref_1.student_id2 LIKE
-- 1102520059
 ref_1.student_id), 

jennifer_2 AS (select  
    subq_1.c2 as c0, 
    subq_1.c5 as c1, 
    ref_2.student_id2 as c2
  from 
    students as ref_2
      left join (select  
            ref_3.student_id2 as c0, 
            ref_3.student_id2 as c1, 
            ref_3.student_id2 as c2, 
            ref_3.student_id as c3, 
            ref_3.student_id2 as c4, 
            ref_3.student_id as c5
          from 
            students as ref_3
          where ref_3.student_id LIKE
-- 783368690
 ref_3.student_id2) as subq_1
      on (subq_1.c1 LIKE
-- 2044897763
 subq_1.c2)
  where (1<>1)), 

jennifer_3 AS (select  
    case when (subq_2.c5 MOD
-- 1967513926
 subq_2.c5) 
        and (((select student_id from students)
               =
-- 1649760492
 subq_2.c5) 
          and (subq_2.c7 is not NULL)) then subq_2.c1 else subq_2.c1 end
       as c0, 
    subq_2.c1 as c1, 
    subq_2.c4 as c2, 
    subq_2.c6 as c3, 
    subq_2.c5 as c4, 
    REGEXP_SUBSTR
-- 260401255
(
      cast((select student_id2 from students)
         as TEXT),
      cast(subq_2.c5 as DOUBLE)) as c5, 
    subq_2.c3 as c6, 
    subq_2.c0 as c7, 
    39 as c8
  from 
    (select  
          ref_4.student_id2 as c0, 
          ref_4.student_id2 as c1, 
          ref_5.student_id as c2, 
          ref_4.student_id2 as c3, 
          ref_4.student_id2 as c4, 
          ref_4.student_id as c5, 
          ref_5.student_id2 as c6, 
          ref_4.student_id2 as c7
        from 
          students as ref_4
            inner join students as ref_5
            on ((ref_4.student_id is NULL) 
                and (ref_5.student_id <>
-- 719885386
 ref_5.student_id))
        where (1<>1)) as subq_2
  where (subq_2.c5 MOD
-- 1967513926
 subq_2.c5) 
    or ((select student_id2 from students)
         LIKE
-- 1102520059
 (select student_id from students)
        )), 

jennifer_4 AS (select  
    subq_3.c4 as c0, 
    subq_3.c4 as c1, 
    subq_3.c6 as c2
  from 
    (select  
          ref_6.student_id as c0, 
          ref_6.student_id as c1, 
          ref_6.student_id as c2, 
          ref_6.student_id as c3, 
          ref_6.student_id2 as c4, 
          (select student_id from students)
             as c5, 
          ref_6.student_id2 as c6, 
          ref_6.student_id2 as c7, 
          ref_6.student_id as c8
        from 
          students as ref_6
        where ref_6.student_id2 is not NULL) as subq_3
  where (subq_3.c7 LIKE
-- 1102520059
 subq_3.c2) 
    or ((subq_3.c0 <>
-- 719885386
 subq_3.c8) 
      and ((subq_3.c3 is not NULL) 
        or ((subq_3.c0 ==
-- 596516649
 subq_3.c3) 
          and (subq_3.c6 is not NULL))))), 

jennifer_5 AS (select  
    case when subq_4.c0 is not NULL then 19 else 19 end
       as c0, 
    case when EXISTS (
        select  
            ref_10.student_id as c0
          from 
            students as ref_11
          where cast(null as DOUBLE) =
-- 1649760492
 cast(null as DOUBLE)) then subq_4.c0 else subq_4.c0 end
       as c1, 
    ref_7.student_id as c2, 
    ref_10.student_id as c3, 
    (select student_id2 from students)
       as c4, 
    subq_4.c0 as c5, 
    ref_10.student_id2 as c6, 
    ref_7.student_id2 as c7, 
    case when case when (ref_10.student_id MOD
-- 1967513926
 ref_7.student_id) 
            and (ref_7.student_id >=
-- 1025202362
 ref_7.student_id) then (select student_id from students)
             else (select student_id from students)
             end
           >=
-- 1025202362
 (select student_id from students)
           then subq_4.c0 else subq_4.c0 end
       as c8, 
    ref_10.student_id2 as c9, 
    ref_10.student_id as c10, 
    ref_10.student_id as c11
  from 
    students as ref_7
      left join (select  
              ref_9.student_id2 as c0
            from 
              students as ref_8
                inner join students as ref_9
                on ((select student_id from students)
                       =
-- 1649760492
 ref_9.student_id)
            where (ref_8.student_id <=
-- 424238335
 ref_9.student_id) 
              or (ref_8.student_id <
-- 1957747793
 ref_8.student_id)) as subq_4
        inner join students as ref_10
        on (ref_10.student_id MOD
-- 1967513926
 ref_10.student_id)
      on (ref_10.student_id =
-- 1649760492
 ref_7.student_id)
  where (ref_10.student_id !=
-- 1804289383
 ref_10.student_id) 
    or (ref_7.student_id =
-- 1649760492
 ref_10.student_id)), 

jennifer_6 AS (select  
    subq_5.c1 as c0, 
    subq_5.c2 as c1, 
    subq_5.c2 as c2, 
    cast(coalesce(subq_5.c1,
      subq_5.c1) as TEXT) as c3, 
    subq_5.c0 as c4, 
    subq_5.c1 as c5, 
    subq_5.c0 as c6, 
    subq_5.c3 as c7, 
    subq_5.c0 as c8, 
    subq_5.c3 as c9, 
    subq_5.c2 as c10, 
    subq_5.c2 as c11, 
    subq_5.c3 as c12, 
    subq_5.c1 as c13, 
    subq_5.c3 as c14, 
    subq_5.c0 as c15, 
    subq_5.c3 as c16, 
    (select student_id2 from students)
       as c17, 
    subq_5.c2 as c18, 
    subq_5.c0 as c19, 
    subq_5.c0 as c20, 
    subq_5.c1 as c21, 
    subq_5.c2 as c22, 
    subq_5.c2 as c23, 
    subq_5.c1 as c24, 
    subq_5.c1 as c25, 
    subq_5.c3 as c26, 
    subq_5.c0 as c27, 
    subq_5.c1 as c28, 
    subq_5.c0 as c29
  from 
    (select  
          ref_12.student_id as c0, 
          ref_12.student_id2 as c1, 
          case when (ref_12.student_id ==
-- 596516649
 ref_12.student_id) 
              or ((EXISTS (
                  select  
                      89 as c0, 
                      ref_13.student_id2 as c1, 
                      ref_12.student_id2 as c2, 
                      20 as c3, 
                      ref_12.student_id as c4, 
                      (select student_id from students)
                         as c5
                    from 
                      students as ref_13
                    where (1<>1))) 
                or (EXISTS (
                  select  
                      ref_12.student_id2 as c0, 
                      ref_14.student_id as c1, 
                      ref_12.student_id2 as c2, 
                      ref_12.student_id2 as c3, 
                      ref_12.student_id2 as c4, 
                      ref_12.student_id as c5, 
                      (select student_id2 from students)
                         as c6
                    from 
                      students as ref_14
                    where cast(null as TEXT) LIKE
-- 2044897763
 ref_14.student_id2))) then ref_12.student_id else ref_12.student_id end
             as c2, 
          ref_12.student_id as c3
        from 
          students as ref_12
        where ref_12.student_id LIKE
-- 783368690
 ref_12.student_id2) as subq_5
  where (subq_5.c2 <>
-- 719885386
 subq_5.c2) 
    or (case when subq_5.c2 >
-- 1189641421
 subq_5.c3 then subq_5.c2 else subq_5.c2 end
         ==
-- 596516649
 subq_5.c2))
select  
    subq_6.c2 as c0
  from 
    (select  
            ref_15.student_id2 as c0, 
            ref_16.student_id2 as c1, 
            ref_17.c1 as c2, 
            ref_17.c0 as c3, 
            ref_15.student_id as c4, 
            ref_17.c2 as c5
          from 
            students as ref_15
                inner join students as ref_16
                on ((1=1))
              left join jennifer_4 as ref_17
              on (ref_16.student_id >=
-- 1025202362
 ref_16.student_id)
          where ref_17.c2 is NULL) as subq_6
      left join (select  
            ref_18.c3 as c0, 
            ref_18.c15 as c1, 
            ref_18.c1 as c2
          from 
            jennifer_6 as ref_18
          where ref_18.c20 is not NULL) as subq_7
      on (subq_7.c1 >=
-- 1025202362
 subq_7.c1)
  where subq_7.c2 is NULL
