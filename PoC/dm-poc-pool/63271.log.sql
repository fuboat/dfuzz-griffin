WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0, 
    ref_0.student_id as c1
  from 
    students as ref_0
  where (1<>1)), 

jennifer_1 AS (select  
    ref_1.student_id as c0, 
    (select student_id2 from students)
       as c1, 
    ExtractValue
-- 1997343155
(
      cast(ref_1.student_id2 as TEXT),
      cast(cast(coalesce(SUBSTRING
-- 1277103472
(
          cast(ref_1.student_id as DOUBLE)),
        ref_1.student_id2) as TEXT) as TEXT)) as c2, 
    ref_1.student_id2 as c3, 
    ref_1.student_id2 as c4, 
    ref_1.student_id2 as c5, 
    ref_1.student_id as c6, 
    ref_1.student_id as c7, 
    ref_1.student_id2 as c8, 
    ref_1.student_id2 as c9, 
    ref_1.student_id2 as c10, 
    ref_1.student_id as c11, 
    ref_1.student_id2 as c12, 
    ref_1.student_id as c13, 
    ref_1.student_id2 as c14, 
    ref_1.student_id as c15, 
    (select student_id from students)
       as c16, 
    ref_1.student_id as c17, 
    ref_1.student_id2 as c18, 
    (select student_id from students)
       as c19, 
    ref_1.student_id as c20
  from 
    students as ref_1
  where ref_1.student_id LIKE
-- 248573965
 ref_1.student_id2), 

jennifer_2 AS (select  
    ref_3.student_id as c0, 
    subq_0.c0 as c1, 
    (select student_id from students)
       as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    26 as c5, 
    ref_4.student_id2 as c6, 
    ref_3.student_id2 as c7, 
    case when ref_5.student_id >
-- 250374036
 cast(null as DOUBLE) then 46 else 46 end
       as c8, 
    ref_5.student_id2 as c9, 
    ref_3.student_id as c10, 
    case when ((((ref_5.student_id ==
-- 1892349609
 ref_4.student_id) 
              or (subq_0.c0 is NULL)) 
            or (ref_5.student_id >
-- 250374036
 ref_3.student_id)) 
          and (EXISTS (
            select  
                70 as c0, 
                ref_4.student_id2 as c1, 
                subq_0.c0 as c2, 
                ref_5.student_id as c3, 
                ref_6.student_id as c4, 
                ref_6.student_id as c5, 
                ref_7.student_id2 as c6, 
                (select student_id2 from students)
                   as c7, 
                subq_0.c0 as c8, 
                ref_4.student_id as c9, 
                ref_5.student_id as c10, 
                4 as c11, 
                ref_4.student_id2 as c12, 
                (select student_id from students)
                   as c13, 
                ref_4.student_id2 as c14, 
                ref_3.student_id2 as c15, 
                ref_4.student_id2 as c16, 
                ref_5.student_id2 as c17, 
                ref_6.student_id2 as c18, 
                ref_7.student_id as c19
              from 
                students as ref_6
                  inner join students as ref_7
                  on ((ref_3.student_id MOD
-- 1960840507
 cast(null as DOUBLE)) 
                      and (ref_7.student_id is NULL))
              where (1<>1)))) 
        or ((ref_5.student_id !=
-- 2015300301
 ref_5.student_id) 
          or (ref_5.student_id is not NULL)) then ref_3.student_id2 else ref_3.student_id2 end
       as c11, 
    subq_0.c0 as c12, 
    (select student_id2 from students)
       as c13, 
    ref_3.student_id2 as c14, 
    ref_3.student_id as c15, 
    ref_4.student_id2 as c16, 
    15 as c17, 
    subq_0.c0 as c18, 
    ref_5.student_id as c19, 
    subq_0.c0 as c20, 
    46 as c21, 
    ref_3.student_id2 as c22, 
    73 as c23
  from 
    (select  
            ref_2.student_id2 as c0
          from 
            students as ref_2
          where ref_2.student_id is not NULL) as subq_0
      right join students as ref_3
          right join students as ref_4
          on (ref_3.student_id = ref_4.student_id )
        left join students as ref_5
        on (((ref_5.student_id >
-- 250374036
 ref_5.student_id) 
              or (((1=1)) 
                and ((ref_4.student_id <
-- 932163249
 ref_3.student_id) 
                  or ((1<>1))))) 
            and (ref_4.student_id =
-- 1531673052
 ref_3.student_id))
      on (LTRIM
-- 223920278
(
            cast(ref_3.student_id as DOUBLE)) >
-- 250374036
 ref_3.student_id)
  where (cast(null as DOUBLE) <
-- 932163249
 ref_4.student_id) 
    and (ref_4.student_id <=
-- 1981451587
 ref_5.student_id)), 

jennifer_3 AS (select  
    subq_2.c1 as c0, 
    (select student_id from students)
       as c1, 
    cast(coalesce(case when subq_2.c1 is not NULL then subq_2.c1 else subq_2.c1 end
        ,
      subq_2.c1) as TEXT) as c2, 
    subq_2.c1 as c3, 
    (select student_id2 from students)
       as c4, 
    subq_2.c0 as c5, 
    SEC_TO_TIME
-- 417080398
(
      cast(cast(null as DOUBLE) as DOUBLE)) as c6, 
    case when case when (select student_id from students)
               <>
-- 998437372
 cast(null as DOUBLE) then (select student_id from students)
             else (select student_id from students)
             end
           =
-- 1531673052
 case when (((1=1)) 
              or (cast(null as DOUBLE) >
-- 250374036
 cast(null as DOUBLE))) 
            or ((((1<>1)) 
                or ((((select student_id from students)
                         LIKE
-- 248573965
 subq_2.c1) 
                    or (cast(null as DOUBLE) !=
-- 2015300301
 cast(null as DOUBLE))) 
                  or (subq_2.c0 is NULL))) 
              or ((1<>1))) then cast(null as DOUBLE) else cast(null as DOUBLE) end
           then cast(coalesce(subq_2.c1,
        subq_2.c1) as TEXT) else cast(coalesce(subq_2.c1,
        subq_2.c1) as TEXT) end
       as c7, 
    (select student_id from students)
       as c8, 
    subq_2.c0 as c9, 
    subq_2.c1 as c10
  from 
    (select  
          98 as c0, 
          case when EXISTS (
              select  
                  subq_1.c0 as c0, 
                  12 as c1
                from 
                  students as ref_9
                where (select student_id from students)
                     LIKE
-- 248573965
 subq_1.c0) then subq_1.c0 else subq_1.c0 end
             as c1
        from 
          (select  
                ref_8.student_id2 as c0
              from 
                students as ref_8
              where ref_8.student_id <=
-- 1981451587
 ref_8.student_id) as subq_1
        where (cast(null as DOUBLE) <=
-- 1981451587
 (select student_id from students)
              ) 
          or (subq_1.c0 is NULL)) as subq_2
  where cast(nullif(case when (select student_id from students)
             is NULL then cast(nullif(case when (EXISTS (
                select  
                    subq_2.c0 as c0, 
                    (select student_id2 from students)
                       as c1, 
                    ref_10.student_id2 as c2, 
                    ref_10.student_id as c3, 
                    subq_2.c1 as c4, 
                    ref_10.student_id as c5, 
                    ref_10.student_id2 as c6, 
                    ref_10.student_id2 as c7, 
                    subq_2.c1 as c8, 
                    subq_2.c1 as c9, 
                    subq_2.c0 as c10, 
                    subq_2.c1 as c11
                  from 
                    students as ref_10
                  where subq_2.c1 LIKE
-- 109672009
 subq_2.c1)) 
              or (cast(null as DOUBLE) >=
-- 483911450
 cast(null as DOUBLE)) then (select student_id from students)
               else (select student_id from students)
               end
            ,
          cast(null as DOUBLE)) as DOUBLE) else cast(nullif(case when (EXISTS (
                select  
                    subq_2.c0 as c0, 
                    (select student_id2 from students)
                       as c1, 
                    ref_10.student_id2 as c2, 
                    ref_10.student_id as c3, 
                    subq_2.c1 as c4, 
                    ref_10.student_id as c5, 
                    ref_10.student_id2 as c6, 
                    ref_10.student_id2 as c7, 
                    subq_2.c1 as c8, 
                    subq_2.c1 as c9, 
                    subq_2.c0 as c10, 
                    subq_2.c1 as c11
                  from 
                    students as ref_10
                  where subq_2.c1 LIKE
-- 109672009
 subq_2.c1)) 
              or (cast(null as DOUBLE) >=
-- 483911450
 cast(null as DOUBLE)) then (select student_id from students)
               else (select student_id from students)
               end
            ,
          cast(null as DOUBLE)) as DOUBLE) end
        ,
      case when subq_2.c0 is not NULL then cast(coalesce((select student_id from students)
            ,
          (select student_id from students)
            ) as DOUBLE) else cast(coalesce((select student_id from students)
            ,
          (select student_id from students)
            ) as DOUBLE) end
        ) as DOUBLE) LIKE
-- 248573965
 subq_2.c1)
select  
    subq_4.c15 as c0, 
    subq_3.c2 as c1, 
    subq_5.c2 as c2
  from 
    (select  
                ref_11.student_id as c0, 
                ref_11.student_id as c1, 
                ref_11.student_id2 as c2
              from 
                students as ref_11
              where ((ref_11.student_id !=
-- 2015300301
 ref_11.student_id) 
                  or (ref_11.student_id2 LIKE
-- 1671196046
 ref_11.student_id)) 
                or (ref_11.student_id !=
-- 2015300301
 ref_11.student_id)) as subq_3
          left join students as ref_12
          on (ref_12.student_id2 is NULL)
        inner join (select  
              ref_14.student_id as c0, 
              ref_14.student_id2 as c1, 
              ref_13.c17 as c2, 
              ref_13.c10 as c3, 
              ref_13.c12 as c4, 
              ref_14.student_id2 as c5, 
              ref_13.c15 as c6, 
              ref_14.student_id as c7, 
              81 as c8, 
              ref_13.c14 as c9, 
              19 as c10, 
              ref_13.c16 as c11, 
              ref_14.student_id as c12, 
              ref_13.c19 as c13, 
              ref_13.c1 as c14, 
              ref_13.c15 as c15, 
              ref_13.c13 as c16, 
              91 as c17
            from 
              jennifer_2 as ref_13
                right join students as ref_14
                on ((ref_13.c16 LIKE
-- 109672009
 ref_13.c4) 
                    or (EXISTS (
                      select  
                          ref_15.student_id2 as c0, 
                          ref_13.c7 as c1, 
                          ref_15.student_id as c2, 
                          ref_14.student_id2 as c3, 
                          ref_13.c16 as c4, 
                          ref_14.student_id as c5
                        from 
                          students as ref_15
                        where ((ref_13.c0 LIKE
-- 1090778224
 ref_13.c10) 
                            or ((1=1))) 
                          or (ref_14.student_id LIKE
-- 248573965
 ref_13.c22))))
            where ref_13.c14 LIKE
-- 109672009
 ref_13.c18) as subq_4
        on (subq_4.c13 >=
-- 483911450
 subq_3.c1)
      inner join (select  
            ref_17.c1 as c0, 
            ref_17.c3 as c1, 
            (select student_id2 from students)
               as c2, 
            ref_16.student_id2 as c3, 
            ref_16.student_id2 as c4
          from 
            students as ref_16
              left join jennifer_3 as ref_17
              on (((1<>1)) 
                  and (ref_17.c0 is NULL))
          where ref_17.c8 >=
-- 483911450
 (select student_id from students)
              ) as subq_5
      on ((subq_5.c0 <=
-- 1981451587
 cast(null as DOUBLE)) 
          and (((1<>1)) 
            or ((((subq_4.c13 >
-- 250374036
 subq_4.c0) 
                  or (subq_4.c7 <=
-- 1981451587
 ref_12.student_id)) 
                or ((subq_4.c1 LIKE
-- 109672009
 subq_5.c3) 
                  and ((1<>1)))) 
              or (subq_3.c1 <>
-- 998437372
 subq_4.c15))))
  where (((1=1)) 
      or (((subq_4.c3 >
-- 250374036
 subq_3.c1) 
          or ((select student_id from students)
               <=
-- 1981451587
 ref_12.student_id)) 
        or (ref_12.student_id2 is not NULL))) 
    and (ref_12.student_id =
-- 1531673052
 subq_5.c0)
