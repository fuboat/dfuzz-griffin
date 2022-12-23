WITH 
jennifer_0 AS (select  
    cast(coalesce(ref_0.student_id2,
      (select student_id2 from students)
        ) as TEXT) as c0, 
    ref_0.student_id2 as c1
  from 
    students as ref_0
  where ref_0.student_id2 is NULL), 

jennifer_1 AS (select  
    subq_0.c5 as c0, 
    subq_0.c9 as c1
  from 
    (select  
          ref_1.student_id as c0, 
          ref_1.student_id2 as c1, 
          36 as c2, 
          ref_1.student_id as c3, 
          ref_1.student_id2 as c4, 
          ref_1.student_id as c5, 
          ref_1.student_id2 as c6, 
          ref_1.student_id as c7, 
          36 as c8, 
          ref_1.student_id as c9, 
          ref_1.student_id as c10, 
          (select student_id2 from students)
             as c11, 
          ref_1.student_id as c12, 
          ref_1.student_id as c13
        from 
          students as ref_1
        where ref_1.student_id LIKE
-- 1484611937
 ref_1.student_id) as subq_0
  where subq_0.c12 <>
-- 465487008
 subq_0.c5), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c4 as c1, 
    subq_1.c2 as c2, 
    subq_1.c4 as c3, 
    subq_1.c0 as c4, 
    cast(nullif(subq_1.c0,
      subq_1.c0) as DOUBLE) as c5, 
    subq_1.c0 as c6, 
    subq_1.c3 as c7, 
    subq_1.c3 as c8, 
    subq_1.c2 as c9
  from 
    (select  
          ref_2.student_id as c0, 
          ref_2.student_id2 as c1, 
          REGEXP_REPLACE
-- 1350029567
(
            cast(ref_2.student_id2 as TEXT),
            cast(ref_2.student_id as DOUBLE)) as c2, 
          ref_2.student_id as c3, 
          ref_2.student_id2 as c4
        from 
          students as ref_2
        where ((ref_2.student_id >=
-- 199748815
 ref_2.student_id) 
            and (((1<>1)) 
              and (ref_2.student_id <=
-- 33201211
 ref_2.student_id))) 
          and (ref_2.student_id2 LIKE
-- 1052531497
 ref_2.student_id2)) as subq_1
  where (subq_1.c3 LIKE
-- 1484611937
 subq_1.c0) 
    and (subq_1.c3 <=
-- 33201211
 subq_1.c3)), 

jennifer_3 AS (select  
    ref_4.student_id2 as c0
  from 
    students as ref_3
      inner join students as ref_4
        right join (select  
              ref_5.student_id as c0, 
              ref_5.student_id as c1
            from 
              students as ref_5
                right join students as ref_6
                on (ref_5.student_id <
-- 1340975868
 ref_5.student_id)
            where ref_6.student_id is not NULL) as subq_2
        on (ref_4.student_id2 is NULL)
      on (subq_2.c0 !=
-- 1158936519
 (select student_id from students)
            )
  where ((subq_2.c1 ==
-- 1746126265
 ref_3.student_id) 
      and ((cast(coalesce(ref_3.student_id,
            ref_4.student_id) as DOUBLE) <=
-- 33201211
 subq_2.c1) 
        and ((subq_2.c0 ==
-- 1746126265
 (select student_id from students)
              ) 
          or ((select student_id from students)
               ==
-- 1746126265
 ref_3.student_id)))) 
    and ((1<>1))), 

jennifer_4 AS (select  
    subq_3.c0 as c0, 
    case when (cast(null as DOUBLE) >=
-- 199748815
 cast(nullif((select student_id from students)
              ,
            cast(null as DOUBLE)) as DOUBLE)) 
        and ((cast(null as DOUBLE) >=
-- 199748815
 cast(null as DOUBLE)) 
          or ((select student_id from students)
               =
-- 98046499
 cast(null as DOUBLE))) then subq_3.c0 else subq_3.c0 end
       as c1, 
    subq_3.c0 as c2, 
    subq_3.c0 as c3, 
    subq_3.c0 as c4, 
    subq_3.c0 as c5, 
    subq_3.c0 as c6
  from 
    (select  
          case when EXISTS (
              select  
                  ref_8.student_id as c0, 
                  70 as c1, 
                  ref_8.student_id as c2, 
                  ref_7.student_id2 as c3, 
                  ref_7.student_id2 as c4, 
                  ref_7.student_id2 as c5, 
                  ref_7.student_id2 as c6, 
                  ref_8.student_id as c7, 
                  (select student_id from students)
                     as c8, 
                  ref_7.student_id2 as c9, 
                  (select student_id2 from students)
                     as c10, 
                  ref_7.student_id2 as c11, 
                  ref_7.student_id2 as c12, 
                  ref_7.student_id2 as c13, 
                  ref_7.student_id as c14, 
                  ref_8.student_id as c15, 
                  ref_7.student_id2 as c16, 
                  ref_8.student_id2 as c17, 
                  ref_8.student_id as c18
                from 
                  students as ref_8
                where ref_7.student_id2 LIKE
-- 1609347020
 ref_7.student_id) then ref_7.student_id2 else ref_7.student_id2 end
             as c0
        from 
          students as ref_7
        where (ref_7.student_id >=
-- 199748815
 ref_7.student_id) 
          and ((ref_7.student_id >=
-- 199748815
 ref_7.student_id) 
            or ((1=1)))) as subq_3
  where cast(coalesce(WEEKDAY
-- 264737890
(
        cast(cast(null as DOUBLE) as DOUBLE)),
      case when case when ((subq_3.c0 is NULL) 
                or (subq_3.c0 LIKE
-- 1052531497
 subq_3.c0)) 
              or (subq_3.c0 is NULL) then (select student_id from students)
               else (select student_id from students)
               end
             =
-- 98046499
 cast(null as DOUBLE) then cast(coalesce(case when EXISTS (
              select  
                  (select student_id2 from students)
                     as c0, 
                  subq_3.c0 as c1, 
                  ref_9.student_id2 as c2, 
                  ref_9.student_id2 as c3, 
                  ref_9.student_id2 as c4, 
                  subq_3.c0 as c5, 
                  subq_3.c0 as c6, 
                  ref_9.student_id2 as c7, 
                  ref_9.student_id as c8, 
                  ref_9.student_id2 as c9
                from 
                  students as ref_9
                where (ref_9.student_id MOD
-- 1686469254
 ref_9.student_id) 
                  and ((1=1))) then cast(null as DOUBLE) else cast(null as DOUBLE) end
            ,
          (select student_id from students)
            ) as DOUBLE) else cast(coalesce(case when EXISTS (
              select  
                  (select student_id2 from students)
                     as c0, 
                  subq_3.c0 as c1, 
                  ref_9.student_id2 as c2, 
                  ref_9.student_id2 as c3, 
                  ref_9.student_id2 as c4, 
                  subq_3.c0 as c5, 
                  subq_3.c0 as c6, 
                  ref_9.student_id2 as c7, 
                  ref_9.student_id as c8, 
                  ref_9.student_id2 as c9
                from 
                  students as ref_9
                where (ref_9.student_id MOD
-- 1686469254
 ref_9.student_id) 
                  and ((1=1))) then cast(null as DOUBLE) else cast(null as DOUBLE) end
            ,
          (select student_id from students)
            ) as DOUBLE) end
        ) as DOUBLE) !=
-- 1158936519
 case when (select student_id from students)
           LIKE
-- 1484611937
 LOG
-- 1701840990
(
          cast((select student_id from students)
             as DOUBLE)) then case when cast(null as DOUBLE) ==
-- 1746126265
 (select student_id from students)
             then cast(null as DOUBLE) else cast(null as DOUBLE) end
         else case when cast(null as DOUBLE) ==
-- 1746126265
 (select student_id from students)
             then cast(null as DOUBLE) else cast(null as DOUBLE) end
         end
      )
select  
    (select student_id2 from students)
       as c0, 
    ref_11.student_id as c1
  from 
    jennifer_4 as ref_10
      left join students as ref_11
              left join jennifer_2 as ref_12
              on (ref_11.student_id is not NULL)
            right join jennifer_2 as ref_13
            on (ref_12.c7 >
-- 2055235620
 cast(null as DOUBLE))
          inner join jennifer_0 as ref_14
          on (ref_12.c4 is NULL)
        left join (select  
              17 as c0, 
              ref_17.student_id2 as c1, 
              ref_16.c5 as c2
            from 
              students as ref_15
                inner join jennifer_4 as ref_16
                  right join students as ref_17
                  on (ref_17.student_id >
-- 2055235620
 ref_17.student_id)
                on (EXISTS (
                    select  
                        ref_17.student_id as c0
                      from 
                        jennifer_0 as ref_18
                      where ref_15.student_id2 LIKE
-- 1609347020
 ref_17.student_id))
            where (1<>1)) as subq_4
        on ((ref_13.c0 LIKE
-- 1484611937
 ref_12.c0) 
            or (ref_13.c6 LIKE
-- 1484611937
 ref_12.c8))
      on (ref_13.c6 MOD
-- 1686469254
 cast(null as DOUBLE))
  where (ref_12.c5 is not NULL) 
    or (ref_12.c7 is NULL)
