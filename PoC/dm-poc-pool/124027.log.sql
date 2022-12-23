WITH 
jennifer_0 AS (select  
    ref_6.student_id as c0, 
    ref_8.xxxxxxxx as c1
  from 
    (select  
            ref_0.xxxxxxxx as c0, 
            ref_0.xxxxxxxx as c1, 
            ref_0.xxxxxxxx as c2, 
            ref_0.xxxxxxxx as c3, 
            ref_0.xxxxxxxx as c4, 
            ref_0.xxxxxxxx as c5, 
            ref_0.student_id4 as c6, 
            ref_0.student_id4 as c7, 
            ref_0.xxxxxxxx as c8, 
            ref_0.xxxxxxxx as c9, 
            ref_0.xxxxxxxx as c10, 
            ref_0.xxxxxxxx as c11, 
            ref_0.xxxxxxxx as c12, 
            ref_0.xxxxxxxx as c13, 
            ref_0.xxxxxxxx as c14
          from 
            students3 as ref_0
          where ref_0.xxxxxxxx LIKE
-- 1967513926
 ref_0.xxxxxxxx) as subq_0
      right join students as ref_1
                inner join students as ref_2
                  inner join students as ref_3
                  on (ref_2.student_id2 MOD
-- 1365180540
 ref_3.student_id2)
                on (ref_1.student_id3 = ref_3.student_id )
              inner join students as ref_4
              on (ref_3.student_id2 =
-- 596516649
 ref_1.student_id2)
            right join students as ref_5
              inner join students as ref_6
                inner join students as ref_7
                on ((select xxxxxxxx from students3)
                       LIKE
-- 2044897763
 ref_6.student_id3)
              on ((select student_id from students)
                     is not NULL)
            on (ref_1.student_id3 = ref_6.student_id )
          inner join students3 as ref_8
          on (ref_5.student_id3 LIKE
-- 1102520059
 ref_8.xxxxxxxx)
        inner join students as ref_9
          inner join students3 as ref_10
          on ((ref_9.student_id <
-- 424238335
 (select student_id4 from students3)
                  ) 
              and (ref_9.student_id ==
-- 1189641421
 ref_10.student_id4))
        on ((1=1))
      on (subq_0.c6 = ref_5.student_id )
  where ref_5.student_id3 >=
-- 1350490027
 ref_4.student_id2), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c2 as c1
  from 
    students3 as ref_11
        left join students3 as ref_12
            right join students as ref_13
            on (ref_12.student_id4 = ref_13.student_id )
          inner join (select  
                ref_14.xxxxxxxx as c0, 
                ref_14.student_id4 as c1, 
                ref_14.xxxxxxxx as c2, 
                (select student_id4 from students3)
                   as c3
              from 
                students3 as ref_14
              where ((((ref_14.student_id4 is not NULL) 
                      or ((select student_id from students)
                           LIKE
-- 783368690
 ref_14.student_id4)) 
                    or ((1=1))) 
                  and (ref_14.student_id4 LIKE
-- 783368690
 ref_14.student_id4)) 
                and ((1=1))) as subq_1
          on (((select xxxxxxxx from students3)
                   LIKE
-- 2044897763
 ref_13.student_id3) 
              and (((1=1)) 
                or (EXISTS (
                  select  
                      ref_13.student_id as c0, 
                      ref_12.student_id4 as c1
                    from 
                      students as ref_15
                    where ref_15.student_id2 <
-- 424238335
 ref_12.student_id4))))
        on (ref_11.student_id4 is NULL)
      left join (select  
            ref_17.xxxxxxxx as c0, 
            (select student_id3 from students)
               as c1
          from 
            students as ref_16
              inner join students3 as ref_17
              on (((((1<>1)) 
                      and (ref_16.student_id2 is not NULL)) 
                    and (ref_17.student_id4 is not NULL)) 
                  and ((1<>1)))
          where EXISTS (
            select  
                ref_16.student_id3 as c0, 
                ref_17.student_id4 as c1, 
                ref_17.student_id4 as c2, 
                ref_18.student_id3 as c3, 
                ref_18.student_id2 as c4, 
                ref_16.student_id as c5, 
                95 as c6
              from 
                students as ref_18
              where (ref_17.xxxxxxxx LIKE
-- 1967513926
 ref_17.xxxxxxxx) 
                or (EXISTS (
                  select  
                      ref_19.student_id3 as c0
                    from 
                      students as ref_19
                    where (1=1))))) as subq_2
      on (subq_1.c1 <>
-- 1649760492
 subq_1.c3)
  where (ref_13.student_id2 <>
-- 1649760492
 ref_12.student_id4) 
    and (EXISTS (
      select  
          ref_12.xxxxxxxx as c0, 
          ref_13.student_id3 as c1, 
          subq_1.c2 as c2, 
          ref_20.student_id as c3, 
          ref_13.student_id as c4, 
          (select student_id4 from students3)
             as c5, 
          ref_20.student_id as c6, 
          subq_1.c1 as c7, 
          ref_11.student_id4 as c8, 
          ref_11.xxxxxxxx as c9, 
          (select student_id4 from students3)
             as c10
        from 
          students as ref_20
        where (subq_1.c1 >=
-- 1350490027
 68) 
          and ((ref_20.student_id <=
-- 719885386
 22) 
            and ((select student_id4 from students3)
                 <=
-- 719885386
 subq_1.c1))))), 

jennifer_2 AS (select  
    ref_21.xxxxxxxx as c0, 
    cast(nullif(80,
      ref_21.student_id4) as INT) as c1, 
    ref_21.student_id4 as c2, 
    ref_21.student_id4 as c3, 
    ref_21.xxxxxxxx as c4, 
    cast(nullif(ref_21.student_id4,
      ref_21.student_id4) as INT) as c5, 
    case when (ref_21.student_id4 <
-- 424238335
 ref_21.student_id4) 
        or (ref_21.student_id4 <=
-- 719885386
 ref_21.student_id4) then 71 else 71 end
       as c6
  from 
    students3 as ref_21
  where ((1<>1)) 
    or ((1=1))), 

jennifer_3 AS (select  
    subq_3.c3 as c0, 
    subq_3.c2 as c1, 
    subq_3.c6 as c2, 
    REPLACE
-- 292218004
(
      cast(subq_3.c11 as INT),
      cast(subq_3.c9 as INT)) as c3, 
    subq_3.c3 as c4, 
    subq_3.c1 as c5, 
    subq_3.c13 as c6, 
    cast(coalesce(subq_3.c13,
      46) as INT) as c7, 
    subq_3.c15 as c8, 
    subq_3.c15 as c9, 
    7 as c10, 
    subq_3.c2 as c11, 
    CHAR_LENGTH
-- 2084420925
(
      cast(subq_3.c12 as TEXT)) as c12, 
    subq_3.c8 as c13
  from 
    (select  
          ref_22.student_id as c0, 
          ref_22.student_id2 as c1, 
          ref_22.student_id3 as c2, 
          ref_22.student_id3 as c3, 
          ref_22.student_id as c4, 
          ref_22.student_id as c5, 
          36 as c6, 
          ref_22.student_id as c7, 
          ref_22.student_id as c8, 
          ref_22.student_id3 as c9, 
          ref_22.student_id3 as c10, 
          ref_22.student_id as c11, 
          (select xxxxxxxx from students3)
             as c12, 
          ref_22.student_id2 as c13, 
          ref_22.student_id as c14, 
          ref_22.student_id as c15
        from 
          students as ref_22
        where ref_22.student_id >
-- 1025202362
 ref_22.student_id3) as subq_3
  where DEGREES
-- 1194953865
(
      cast(subq_3.c1 as INT)) is NULL), 

jennifer_4 AS (select  
    ref_24.student_id4 as c0, 
    ref_24.xxxxxxxx as c1, 
    ref_23.student_id2 as c2, 
    78 as c3, 
    ref_24.student_id4 as c4
  from 
    students as ref_23
      inner join students3 as ref_24
      on ((select student_id from students)
             <>
-- 1649760492
 (select student_id4 from students3)
            )
  where ref_23.student_id2 !=
-- 1804289383
 ref_23.student_id)
select  
    subq_4.c2 as c0
  from 
    (select  
          ref_25.c0 as c0, 
          ref_25.c1 as c1, 
          ref_25.c2 as c2, 
          ref_25.c2 as c3
        from 
          jennifer_4 as ref_25
        where ref_25.c0 <>
-- 1649760492
 ref_25.c3) as subq_4
  where EXISTS (
    select  
        ref_26.student_id4 as c0, 
        subq_4.c1 as c1, 
        ref_26.student_id4 as c2, 
        subq_4.c0 as c3, 
        ref_26.xxxxxxxx as c4, 
        ref_26.xxxxxxxx as c5, 
        24 as c6, 
        case when subq_4.c0 LIKE
-- 783368690
 (select student_id from students)
               then ref_26.student_id4 else ref_26.student_id4 end
           as c7
      from 
        students3 as ref_26
      where case when (subq_4.c1 is not NULL) 
            or (EXISTS (
              select  
                  81 as c0, 
                  ref_26.xxxxxxxx as c1
                from 
                  students3 as ref_27
                where (1<>1))) then ref_26.student_id4 else ref_26.student_id4 end
           >
-- 1025202362
 subq_4.c2)
