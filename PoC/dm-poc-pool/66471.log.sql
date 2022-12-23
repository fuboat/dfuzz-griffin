WITH 
jennifer_0 AS (select  
    subq_1.c1 as c0, 
    case when (subq_1.c0 LIKE
-- 1967787158
 subq_1.c2) 
        and (subq_1.c2 LIKE
-- 1963140091
 subq_1.c0) then subq_1.c0 else subq_1.c0 end
       as c1, 
    subq_1.c2 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    case when subq_1.c2 LIKE
-- 1963140091
 subq_1.c0 then 33 else 33 end
       as c5, 
    cast(coalesce(subq_1.c1,
      subq_1.c0) as DOUBLE) as c6, 
    subq_1.c1 as c7, 
    subq_1.c1 as c8, 
    subq_1.c2 as c9, 
    (select student_id2 from students)
       as c10, 
    subq_1.c0 as c11
  from 
    (select  
          subq_0.c7 as c0, 
          subq_0.c7 as c1, 
          subq_0.c3 as c2
        from 
          (select  
                ref_0.student_id as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id2 as c3, 
                ref_0.student_id2 as c4, 
                ref_0.student_id2 as c5, 
                ref_0.student_id as c6, 
                ref_0.student_id as c7
              from 
                students as ref_0
              where ref_0.student_id LIKE
-- 1622595011
 ref_0.student_id) as subq_0
        where (1=1)) as subq_1
  where subq_1.c1 >=
-- 2023159745
 subq_1.c0), 

jennifer_1 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2, 
    subq_2.c0 as c3, 
    UNHEX
-- 1924147554
(
      cast(case when subq_2.c0 is not NULL then (select student_id from students)
           else (select student_id from students)
           end
         as DOUBLE)) as c4, 
    subq_2.c0 as c5, 
    subq_2.c0 as c6, 
    subq_2.c0 as c7
  from 
    (select  
          ref_3.student_id2 as c0
        from 
          students as ref_3
            inner join students as ref_4
            on (ref_3.student_id = ref_4.student_id )
        where ref_4.student_id !=
-- 317457580
 ref_3.student_id) as subq_2
  where cast(coalesce(case when cast(null as DOUBLE) <>
-- 2136363551
 cast(null as DOUBLE) then cast(null as DOUBLE) else cast(null as DOUBLE) end
        ,
      REPLICATE
-- 267414135
(
        cast(ROUND
-- 812599179
(
          cast(subq_2.c0 as TEXT),
          cast((select student_id from students)
             as DOUBLE)) as TEXT),
        cast(ASCII
-- 475770520
(
          cast((select student_id from students)
             as DOUBLE)) as DOUBLE))) as DOUBLE) !=
-- 317457580
 cast(null as DOUBLE)), 

jennifer_2 AS (select  
    cast(nullif(subq_4.c0,
      subq_4.c0) as INT) as c0, 
    subq_4.c1 as c1, 
    subq_4.c0 as c2, 
    cast(coalesce(subq_4.c1,
      subq_4.c1) as DOUBLE) as c3, 
    cast(nullif(subq_4.c0,
      subq_4.c0) as INT) as c4, 
    subq_4.c1 as c5, 
    subq_4.c1 as c6, 
    subq_4.c0 as c7, 
    case when subq_4.c1 !=
-- 317457580
 subq_4.c1 then subq_4.c0 else subq_4.c0 end
       as c8, 
    subq_4.c1 as c9, 
    subq_4.c0 as c10, 
    subq_4.c1 as c11, 
    subq_4.c0 as c12, 
    subq_4.c1 as c13, 
    subq_4.c0 as c14, 
    subq_4.c1 as c15, 
    subq_4.c1 as c16, 
    subq_4.c0 as c17, 
    subq_4.c0 as c18, 
    subq_4.c0 as c19, 
    subq_4.c1 as c20, 
    subq_4.c1 as c21, 
    subq_4.c1 as c22, 
    subq_4.c0 as c23
  from 
    (select  
          34 as c0, 
          case when ((1=1)) 
              and (((subq_3.c2 LIKE
-- 529508606
 subq_3.c1) 
                  and (EXISTS (
                    select  
                        71 as c0
                      from 
                        students as ref_6
                      where ((select student_id from students)
                             LIKE
-- 1967787158
 subq_3.c7) 
                        and (subq_3.c3 LIKE
-- 1963140091
 subq_3.c0)))) 
                or ((subq_3.c5 <=
-- 1835913922
 subq_3.c5) 
                  and ((subq_3.c2 is NULL) 
                    or (subq_3.c0 is NULL)))) then subq_3.c0 else subq_3.c0 end
             as c1
        from 
          (select  
                ref_5.student_id as c0, 
                ref_5.student_id2 as c1, 
                ref_5.student_id2 as c2, 
                ref_5.student_id2 as c3, 
                64 as c4, 
                ref_5.student_id as c5, 
                ref_5.student_id2 as c6, 
                ref_5.student_id2 as c7
              from 
                students as ref_5
              where (7 is NULL) 
                or (ref_5.student_id <
-- 1781801511
 ref_5.student_id)) as subq_3
        where subq_3.c6 LIKE
-- 529508606
 subq_3.c1) as subq_4
  where ((select student_id2 from students)
         LIKE
-- 529508606
 RIGHT
-- 1227248175
(
        cast(SUBSTR
-- 1801872382
(
          cast(subq_4.c1 as DOUBLE),
          cast(subq_4.c1 as DOUBLE)) as TEXT),
        cast(subq_4.c1 as DOUBLE))) 
    or ((subq_4.c1 MOD
-- 353350916
 subq_4.c1) 
      and ((((subq_4.c1 ==
-- 606189876
 subq_4.c1) 
            and (subq_4.c1 MOD
-- 353350916
 subq_4.c1)) 
          or (EXISTS (
            select  
                subq_4.c1 as c0, 
                ref_10.student_id2 as c1, 
                subq_4.c1 as c2, 
                ref_10.student_id2 as c3, 
                subq_4.c0 as c4, 
                ref_9.student_id2 as c5
              from 
                students as ref_9
                  left join students as ref_10
                  on ((subq_4.c1 <>
-- 2136363551
 subq_4.c1) 
                      or (EXISTS (
                        select  
                            subq_4.c1 as c0
                          from 
                            students as ref_11
                          where EXISTS (
                            select  
                                ref_11.student_id2 as c0, 
                                ref_11.student_id2 as c1
                              from 
                                students as ref_12
                              where (ref_12.student_id >
-- 1123735140
 ref_9.student_id) 
                                and ((((1=1)) 
                                    and ((cast(null as DOUBLE) >
-- 1123735140
 ref_10.student_id) 
                                      or (ref_11.student_id =
-- 1932649716
 ref_10.student_id))) 
                                  and (ref_11.student_id2 is not NULL))))))
              where ref_10.student_id2 LIKE
-- 1963140091
 subq_4.c1))) 
        or (subq_4.c1 LIKE
-- 1967787158
 (select student_id2 from students)
            ))))
select  
    ref_22.student_id2 as c0, 
    subq_6.c0 as c1, 
    ref_24.student_id as c2, 
    ref_19.student_id as c3
  from 
    (select  
                ref_13.c3 as c0, 
                ref_13.c1 as c1, 
                ref_13.c1 as c2, 
                ref_13.c10 as c3, 
                ref_13.c7 as c4, 
                ref_13.c4 as c5, 
                ref_13.c8 as c6, 
                ref_13.c10 as c7, 
                ref_13.c10 as c8, 
                ref_13.c9 as c9, 
                ref_13.c5 as c10, 
                ref_13.c9 as c11, 
                ref_13.c1 as c12, 
                ref_13.c10 as c13, 
                ref_13.c0 as c14, 
                60 as c15, 
                ref_13.c3 as c16, 
                ref_13.c4 as c17, 
                ref_13.c5 as c18, 
                6 as c19, 
                ref_13.c11 as c20
              from 
                jennifer_0 as ref_13
              where ref_13.c3 ==
-- 606189876
 ref_13.c0) as subq_5
          right join jennifer_0 as ref_14
            inner join students as ref_15
            on (cast(null as DOUBLE) <=
-- 1835913922
 ref_14.c7)
          on (subq_5.c0 = ref_14.c0 )
        inner join (select  
              ref_16.student_id2 as c0
            from 
              students as ref_16
            where (ref_16.student_id LIKE
-- 1967787158
 ref_16.student_id2) 
              or (ref_16.student_id =
-- 1932649716
 ref_16.student_id)) as subq_6
        on (subq_5.c12 =
-- 1932649716
 subq_5.c4)
      inner join students as ref_17
            inner join students as ref_18
            on ((1<>1))
          left join students as ref_19
          on (ref_19.student_id !=
-- 317457580
 ref_18.student_id)
        inner join jennifer_0 as ref_20
          inner join students as ref_21
            inner join students as ref_22
                right join jennifer_2 as ref_23
                on (ref_22.student_id2 LIKE
-- 1963140091
 ref_23.c5)
              left join students as ref_24
              on ((1<>1))
            on ((1=1))
          on ((ref_20.c8 MOD
-- 353350916
 ref_20.c6) 
              and (EXISTS (
                select  
                    ref_25.student_id2 as c0, 
                    ref_25.student_id as c1, 
                    ref_21.student_id2 as c2, 
                    ref_24.student_id2 as c3, 
                    ref_20.c5 as c4, 
                    ref_22.student_id as c5, 
                    (select student_id from students)
                       as c6, 
                    ref_20.c3 as c7, 
                    ref_23.c22 as c8
                  from 
                    students as ref_25
                  where ref_22.student_id2 is not NULL)))
        on (ref_22.student_id is not NULL)
      on (((ref_23.c15 !=
-- 317457580
 ref_19.student_id) 
            or (((1<>1)) 
              or (ref_20.c4 !=
-- 317457580
 subq_5.c20))) 
          and ((ref_21.student_id >=
-- 2023159745
 ref_24.student_id) 
            and (ref_23.c9 >=
-- 2023159745
 ref_23.c1)))
  where (select student_id from students)
       <>
-- 2136363551
 ref_20.c4
