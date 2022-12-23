WITH 
jennifer_0 AS (select  
    subq_0.c5 as c0, 
    subq_0.c4 as c1, 
    subq_0.c0 as c2, 
    subq_0.c6 as c3, 
    subq_0.c7 as c4, 
    subq_0.c4 as c5
  from 
    (select  
          ref_2.student_id2 as c0, 
          ref_3.student_id as c1, 
          ref_1.student_id as c2, 
          ref_0.student_id as c3, 
          (select student_id2 from students)
             as c4, 
          79 as c5, 
          ref_1.student_id as c6, 
          ref_0.student_id2 as c7, 
          ref_1.student_id as c8
        from 
          students as ref_0
                inner join students as ref_1
                on ((1<>1))
              inner join students as ref_2
              on (ref_1.student_id2 = ref_2.student_id2 )
            left join students as ref_3
            on ((1<>1))
        where ref_1.student_id2 >
-- 2121624772
 (select student_id2 from students)
            ) as subq_0
  where EXISTS (
    select  
        ref_4.student_id2 as c0, 
        ref_4.student_id as c1, 
        86 as c2, 
        (select student_id from students)
           as c3, 
        subq_0.c3 as c4, 
        (select student_id2 from students)
           as c5, 
        subq_0.c3 as c6, 
        case when ((select student_id2 from students)
                 MOD
-- 912484362
 subq_0.c7) 
            or (ref_4.student_id is NULL) then subq_0.c1 else subq_0.c1 end
           as c7, 
        cast(coalesce((select student_id from students)
            ,
          subq_0.c8) as BLOB) as c8
      from 
        students as ref_4
      where (subq_0.c7 MOD
-- 912484362
 subq_0.c0) 
        and (subq_0.c2 is not NULL))), 

jennifer_1 AS (select  
    ref_6.student_id as c0, 
    subq_1.c2 as c1, 
    subq_2.c0 as c2, 
    ref_6.student_id as c3, 
    subq_2.c0 as c4, 
    subq_1.c0 as c5, 
    43 as c6, 
    ref_6.student_id2 as c7, 
    subq_2.c0 as c8, 
    subq_1.c1 as c9, 
    ref_6.student_id as c10, 
    ref_5.student_id2 as c11, 
    ref_6.student_id2 as c12, 
    ref_5.student_id2 as c13, 
    subq_2.c0 as c14
  from 
    students as ref_5
          inner join students as ref_6
          on ((((select student_id from students)
                     is not NULL) 
                and (ref_5.student_id2 is NULL)) 
              or (ref_6.student_id2 <
-- 1729484654
 ref_5.student_id2))
        inner join (select  
              ref_7.student_id as c0, 
              ref_7.student_id2 as c1, 
              ref_7.student_id2 as c2, 
              ref_7.student_id as c3
            from 
              students as ref_7
            where ref_7.student_id2 is not NULL) as subq_1
        on (ref_5.student_id2 is NULL)
      right join (select  
            ref_9.student_id as c0, 
            ref_8.student_id2 as c1, 
            21 as c2
          from 
            students as ref_8
              left join students as ref_9
                left join students as ref_10
                on (ref_10.student_id2 >
-- 2121624772
 ref_10.student_id2)
              on (ref_9.student_id2 <>
-- 437765757
 ref_10.student_id2)
          where ((ref_9.student_id2 !=
-- 500467702
 (select student_id2 from students)
                  ) 
              or (ref_9.student_id2 !=
-- 500467702
 ref_10.student_id2)) 
            and ((select student_id2 from students)
                 ==
-- 1547147567
 ref_10.student_id2)) as subq_2
      on (subq_1.c0 is not NULL)
  where subq_1.c1 LIKE
-- 642966376
 ref_6.student_id2), 

jennifer_2 AS (select  
    ref_12.student_id2 as c0
  from 
    (select  
              ref_11.student_id2 as c0, 
              ref_11.student_id2 as c1
            from 
              students as ref_11
            where ref_11.student_id2 =
-- 357037062
 ref_11.student_id2) as subq_3
        left join students as ref_12
        on (subq_3.c1 !=
-- 500467702
 subq_3.c0)
      inner join (select  
              ref_13.student_id2 as c0, 
              ref_13.student_id2 as c1, 
              ref_13.student_id2 as c2
            from 
              students as ref_13
            where ref_13.student_id2 ==
-- 1547147567
 ref_13.student_id2) as subq_4
        inner join students as ref_14
        on (((subq_4.c1 >=
-- 1745202977
 7) 
              and (EXISTS (
                select  
                    ref_14.student_id as c0, 
                    ref_14.student_id2 as c1, 
                    subq_4.c0 as c2, 
                    ref_15.student_id2 as c3, 
                    (select student_id from students)
                       as c4, 
                    ref_15.student_id as c5, 
                    ref_15.student_id as c6, 
                    subq_4.c1 as c7, 
                    ref_14.student_id2 as c8
                  from 
                    students as ref_15
                  where ref_14.student_id2 ==
-- 1547147567
 subq_4.c0))) 
            or (subq_4.c2 <
-- 1729484654
 subq_4.c1))
      on (ref_12.student_id2 <
-- 1729484654
 subq_4.c0)
  where cast(nullif(subq_4.c2,
      subq_4.c0) as INT) <
-- 1729484654
 subq_4.c1), 

jennifer_3 AS (select  
    subq_5.c9 as c0
  from 
    (select  
          ref_16.student_id as c0, 
          ref_16.student_id as c1, 
          ref_16.student_id2 as c2, 
          ref_16.student_id as c3, 
          ref_16.student_id2 as c4, 
          ref_16.student_id2 as c5, 
          (select student_id2 from students)
             as c6, 
          31 as c7, 
          ref_16.student_id2 as c8, 
          case when EXISTS (
              select  
                  ref_17.student_id as c0, 
                  ref_16.student_id as c1, 
                  ref_16.student_id2 as c2, 
                  ref_16.student_id as c3, 
                  ref_16.student_id2 as c4, 
                  ref_16.student_id as c5
                from 
                  students as ref_17
                where ref_17.student_id2 LIKE
-- 642966376
 ref_17.student_id2) then ref_16.student_id2 else ref_16.student_id2 end
             as c9, 
          ref_16.student_id as c10, 
          ref_16.student_id2 as c11, 
          ref_16.student_id2 as c12, 
          7 as c13, 
          ref_16.student_id as c14, 
          ref_16.student_id2 as c15, 
          ref_16.student_id as c16, 
          ref_16.student_id2 as c17, 
          14 as c18, 
          ref_16.student_id as c19, 
          ASIN
-- 1274716492
(
            cast(ref_16.student_id2 as INT)) as c20
        from 
          students as ref_16
        where ref_16.student_id2 <=
-- 976243076
 ref_16.student_id2) as subq_5
  where (subq_5.c6 LIKE
-- 642966376
 subq_5.c5) 
    and ((EXISTS (
        select  
            91 as c0, 
            (select student_id from students)
               as c1, 
            ref_19.student_id as c2, 
            subq_5.c1 as c3, 
            subq_5.c19 as c4, 
            ref_19.student_id2 as c5, 
            ref_19.student_id2 as c6, 
            subq_5.c14 as c7, 
            (select student_id2 from students)
               as c8, 
            ref_18.student_id as c9, 
            subq_5.c11 as c10, 
            ref_19.student_id2 as c11, 
            subq_5.c9 as c12, 
            ref_19.student_id as c13, 
            ref_19.student_id2 as c14, 
            (select student_id from students)
               as c15, 
            subq_5.c9 as c16, 
            subq_5.c8 as c17
          from 
            students as ref_18
              right join students as ref_19
              on (ref_18.student_id2 = ref_19.student_id2 )
          where subq_5.c12 =
-- 357037062
 subq_5.c8)) 
      and (EXISTS (
        select  
            ref_20.student_id2 as c0, 
            ref_21.student_id2 as c1, 
            subq_5.c5 as c2, 
            ref_22.student_id2 as c3, 
            ref_22.student_id2 as c4, 
            ref_20.student_id2 as c5
          from 
            students as ref_20
                left join students as ref_21
                on (ref_21.student_id2 is NULL)
              left join students as ref_22
              on (ref_21.student_id2 = ref_22.student_id2 )
          where subq_5.c14 is NULL)))), 

jennifer_4 AS (select  
    ref_23.student_id as c0, 
    ref_23.student_id as c1, 
    case when ref_23.student_id2 >
-- 2121624772
 ref_23.student_id2 then ref_23.student_id2 else ref_23.student_id2 end
       as c2, 
    case when ref_23.student_id2 ==
-- 1547147567
 ref_23.student_id2 then ref_23.student_id2 else ref_23.student_id2 end
       as c3
  from 
    students as ref_23
  where (LOCATE
-- 233287504
(
        cast(ref_23.student_id2 as INT),
        cast(cast(coalesce(ref_23.student_id2,
          ref_23.student_id2) as INT) as INT)) <>
-- 437765757
 ref_23.student_id2) 
    and ((1<>1))), 

jennifer_5 AS (select  
    ref_24.student_id2 as c0, 
    73 as c1, 
    ref_24.student_id2 as c2, 
    ref_24.student_id as c3, 
    ref_24.student_id as c4, 
    ref_24.student_id2 as c5, 
    TAN
-- 1817632555
(
      cast(21 as INT)) as c6, 
    ref_24.student_id2 as c7, 
    ref_24.student_id as c8, 
    ref_24.student_id as c9
  from 
    students as ref_24
  where ref_24.student_id2 ==
-- 1547147567
 ref_24.student_id2)
select  
    subq_6.c0 as c0, 
    ISNULL
-- 1660655196
(
      cast(subq_6.c2 as BLOB)) as c1, 
    subq_6.c1 as c2, 
    subq_6.c2 as c3
  from 
    (select  
          ref_26.c0 as c0, 
          (select student_id2 from students)
             as c1, 
          ref_25.student_id as c2, 
          ref_28.c0 as c3, 
          ref_28.c0 as c4
        from 
          students as ref_25
            left join jennifer_2 as ref_26
              right join jennifer_3 as ref_27
                left join jennifer_3 as ref_28
                on (ref_28.c0 is NULL)
              on (((ref_28.c0 >
-- 2121624772
 ref_28.c0) 
                    or ((select student_id2 from students)
                         LIKE
-- 642966376
 ref_27.c0)) 
                  or (((EXISTS (
                        select  
                            ref_29.c8 as c0, 
                            ref_27.c0 as c1, 
                            ref_28.c0 as c2
                          from 
                            jennifer_5 as ref_29
                          where ref_29.c7 >=
-- 1745202977
 ref_29.c5)) 
                      and (ref_26.c0 is NULL)) 
                    or (((ref_26.c0 >
-- 2121624772
 ref_27.c0) 
                        or (ref_28.c0 <>
-- 437765757
 ref_27.c0)) 
                      or (ref_26.c0 is not NULL))))
            on (ref_27.c0 =
-- 357037062
 ref_25.student_id2)
        where (ref_26.c0 <>
-- 437765757
 ref_28.c0) 
          or ((select student_id2 from students)
               ==
-- 1547147567
 ref_28.c0)) as subq_6
  where subq_6.c1 >
-- 2121624772
 subq_6.c3
