WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0, 
    ref_0.student_id2 as c1, 
    ref_0.student_id as c2, 
    ref_0.student_id2 as c3, 
    ref_0.student_id as c4, 
    case when (1=1) then ref_0.student_id else ref_0.student_id end
       as c5, 
    ref_0.student_id as c6, 
    ref_0.student_id as c7, 
    ref_0.student_id as c8, 
    ref_0.student_id2 as c9, 
    ref_0.student_id2 as c10, 
    ref_0.student_id as c11, 
    ref_0.student_id as c12, 
    ref_0.student_id2 as c13, 
    ref_0.student_id as c14, 
    77 as c15
  from 
    students as ref_0
  where ref_0.student_id2 is NULL), 

jennifer_1 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    REPLACE
-- 780821396
(
      cast(case when ((EXISTS (
              select  
                  subq_0.c0 as c0, 
                  ref_3.student_id as c1, 
                  ref_3.student_id2 as c2, 
                  subq_0.c0 as c3, 
                  subq_0.c0 as c4
                from 
                  students as ref_3
                where ((1=1)) 
                  and (subq_0.c0 is not NULL))) 
            or (subq_0.c0 is NULL)) 
          and ((subq_0.c0 is not NULL) 
            or ((((1=1)) 
                or (subq_0.c0 =
-- 1649760492
 subq_0.c0)) 
              and (subq_0.c0 LIKE
-- 1350490027
 subq_0.c0))) then cast(null as TEXT) else cast(null as TEXT) end
         as TEXT),
      cast(cast(coalesce(subq_0.c0,
        subq_0.c0) as DOUBLE) as DOUBLE)) as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    cast(coalesce(subq_0.c0,
      cast(coalesce(case when subq_0.c0 ==
-- 596516649
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
          ,
        subq_0.c0) as DOUBLE)) as DOUBLE) as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7
  from 
    (select  
          case when EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_2.student_id as c1, 
                  ref_1.student_id2 as c2, 
                  ref_2.student_id as c3, 
                  ref_2.student_id as c4, 
                  ref_1.student_id as c5, 
                  ref_1.student_id as c6, 
                  ref_1.student_id2 as c7
                from 
                  students as ref_2
                where (ref_2.student_id <>
-- 719885386
 cast(null as DOUBLE)) 
                  and (ref_2.student_id2 LIKE
-- 2044897763
 ref_1.student_id2)) then ref_1.student_id else ref_1.student_id end
             as c0
        from 
          students as ref_1
        where ref_1.student_id LIKE
-- 1350490027
 ref_1.student_id) as subq_0
  where (((EXISTS (
          select  
              subq_0.c0 as c0, 
              ref_4.student_id2 as c1, 
              (select student_id from students)
                 as c2, 
              subq_0.c0 as c3, 
              subq_0.c0 as c4
            from 
              students as ref_4
            where (1=1))) 
        or (subq_0.c0 MOD
-- 1967513926
 subq_0.c0)) 
      or ((select student_id2 from students)
           LIKE
-- 2044897763
 case when subq_0.c0 ==
-- 596516649
 subq_0.c0 then (select student_id2 from students)
             else (select student_id2 from students)
             end
          )) 
    or ((select student_id2 from students)
         LIKE
-- 2044897763
 case when (1=1) then IFNULL
-- 438792350
(
          cast(LTRIM
-- 1369321801
(
            cast(subq_0.c0 as DOUBLE)) as TEXT),
          cast(subq_0.c0 as DOUBLE)) else IFNULL
-- 438792350
(
          cast(LTRIM
-- 1369321801
(
            cast(subq_0.c0 as DOUBLE)) as TEXT),
          cast(subq_0.c0 as DOUBLE)) end
        )), 

jennifer_2 AS (select  
    subq_1.c12 as c0, 
    subq_1.c10 as c1, 
    cast(coalesce(subq_1.c7,
      subq_1.c10) as TEXT) as c2, 
    SEC_TO_TIME
-- 1023457753
(
      cast(cast(coalesce(POWER
-- 1973387981
(
          cast(subq_1.c11 as DOUBLE),
          cast(case when subq_1.c3 LIKE
-- 2044897763
 subq_1.c0 then subq_1.c5 else subq_1.c5 end
             as DOUBLE)),
        subq_1.c9) as DOUBLE) as DOUBLE)) as c3, 
    MD5
-- 1473442062
(
      cast(subq_1.c8 as TEXT)) as c4, 
    subq_1.c11 as c5, 
    subq_1.c11 as c6, 
    subq_1.c8 as c7, 
    subq_1.c5 as c8, 
    subq_1.c9 as c9, 
    subq_1.c1 as c10, 
    subq_1.c5 as c11, 
    subq_1.c1 as c12, 
    subq_1.c4 as c13, 
    42 as c14, 
    53 as c15, 
    subq_1.c1 as c16, 
    subq_1.c0 as c17, 
    76 as c18, 
    subq_1.c1 as c19, 
    subq_1.c1 as c20, 
    subq_1.c12 as c21, 
    (select student_id from students)
       as c22, 
    subq_1.c4 as c23, 
    subq_1.c6 as c24, 
    EXP
-- 927612902
(
      cast(subq_1.c11 as DOUBLE)) as c25
  from 
    (select  
          ref_5.student_id2 as c0, 
          ref_5.student_id2 as c1, 
          ref_5.student_id2 as c2, 
          ref_5.student_id2 as c3, 
          20 as c4, 
          ref_5.student_id as c5, 
          ref_5.student_id2 as c6, 
          ref_5.student_id2 as c7, 
          ref_5.student_id2 as c8, 
          (select student_id from students)
             as c9, 
          ref_5.student_id2 as c10, 
          ref_5.student_id as c11, 
          ref_5.student_id2 as c12
        from 
          students as ref_5
        where (EXISTS (
            select  
                ref_5.student_id as c0
              from 
                students as ref_6
              where (1<>1))) 
          or ((cast(null as DOUBLE) >
-- 1189641421
 (select student_id from students)
                ) 
            and (EXISTS (
              select  
                  ref_7.student_id2 as c0, 
                  ref_5.student_id2 as c1, 
                  ref_7.student_id as c2
                from 
                  students as ref_7
                where ((select student_id from students)
                       is NULL) 
                  or (ref_5.student_id ==
-- 596516649
 ref_5.student_id))))) as subq_1
  where EXISTS (
    select  
        subq_3.c4 as c0, 
        subq_1.c8 as c1, 
        subq_3.c8 as c2, 
        subq_3.c1 as c3, 
        subq_1.c11 as c4, 
        subq_1.c12 as c5, 
        subq_3.c0 as c6, 
        subq_3.c0 as c7, 
        subq_2.c11 as c8, 
        subq_3.c3 as c9, 
        10 as c10
      from 
        (select  
                ref_8.student_id2 as c0, 
                subq_1.c9 as c1, 
                subq_1.c4 as c2, 
                ref_8.student_id as c3, 
                ref_8.student_id2 as c4, 
                ref_8.student_id2 as c5, 
                ref_8.student_id2 as c6, 
                subq_1.c6 as c7, 
                subq_1.c0 as c8, 
                subq_1.c6 as c9, 
                ref_8.student_id2 as c10, 
                ref_8.student_id2 as c11, 
                ref_8.student_id as c12, 
                (select student_id from students)
                   as c13, 
                ref_8.student_id2 as c14, 
                ref_8.student_id as c15
              from 
                students as ref_8
              where subq_1.c9 LIKE
-- 1350490027
 cast(null as DOUBLE)) as subq_2
          left join (select  
                subq_1.c9 as c0, 
                subq_1.c4 as c1, 
                subq_1.c3 as c2, 
                ref_9.student_id as c3, 
                subq_1.c12 as c4, 
                subq_1.c4 as c5, 
                subq_1.c9 as c6, 
                ref_9.student_id as c7, 
                ref_9.student_id as c8, 
                ref_9.student_id as c9, 
                subq_1.c0 as c10, 
                ref_9.student_id as c11
              from 
                students as ref_9
              where ref_9.student_id >
-- 1189641421
 subq_1.c5) as subq_3
          on (EXISTS (
              select  
                  subq_1.c12 as c0, 
                  subq_2.c7 as c1, 
                  subq_2.c8 as c2
                from 
                  students as ref_10
                where subq_3.c9 <>
-- 719885386
 subq_3.c3))
      where EXISTS (
        select  
            subq_1.c2 as c0, 
            ref_12.student_id as c1, 
            ref_12.student_id as c2, 
            ref_14.student_id2 as c3, 
            subq_3.c10 as c4, 
            66 as c5, 
            ref_14.student_id2 as c6, 
            37 as c7, 
            subq_1.c1 as c8
          from 
            students as ref_11
              inner join students as ref_12
                inner join students as ref_13
                  right join students as ref_14
                  on (subq_1.c8 LIKE
-- 2044897763
 subq_2.c4)
                on (ref_14.student_id <
-- 1957747793
 subq_3.c11)
              on (EXISTS (
                  select  
                      subq_1.c2 as c0
                    from 
                      students as ref_15
                    where (subq_2.c13 ==
-- 596516649
 subq_1.c11) 
                      or (subq_3.c11 !=
-- 1804289383
 subq_2.c1)))
          where subq_1.c5 LIKE
-- 1350490027
 subq_3.c8)))
select  
    ref_20.c6 as c0, 
    ref_20.c7 as c1, 
    subq_4.c7 as c2, 
    subq_4.c6 as c3, 
    ref_20.c0 as c4, 
    subq_4.c5 as c5, 
    ref_20.c0 as c6, 
    subq_4.c1 as c7, 
    (select student_id2 from students)
       as c8, 
    subq_4.c4 as c9, 
    subq_4.c2 as c10, 
    subq_4.c4 as c11, 
    subq_4.c0 as c12, 
    subq_4.c0 as c13, 
    subq_4.c4 as c14
  from 
    (select  
            ref_19.student_id as c0, 
            ref_18.student_id2 as c1, 
            (select student_id from students)
               as c2, 
            ref_17.student_id2 as c3, 
            ref_19.student_id as c4, 
            ref_19.student_id as c5, 
            ref_17.student_id2 as c6, 
            (select student_id2 from students)
               as c7
          from 
            students as ref_16
                inner join students as ref_17
                on (ref_17.student_id >
-- 1189641421
 ref_16.student_id)
              inner join students as ref_18
                right join students as ref_19
                on (ref_18.student_id = ref_19.student_id )
              on ((select student_id2 from students)
                     is NULL)
          where ref_17.student_id2 LIKE
-- 2044897763
 (select student_id2 from students)
              ) as subq_4
      inner join jennifer_1 as ref_20
      on ((((1=1)) 
            and (ref_20.c6 is NULL)) 
          and (ref_20.c0 is not NULL))
  where subq_4.c2 is not NULL
