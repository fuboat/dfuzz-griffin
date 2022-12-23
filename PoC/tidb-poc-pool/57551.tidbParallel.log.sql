WITH 
jennifer_0 AS (select  
    ref_1.student_id2 as c0, 
    subq_0.c0 as c1, 
    ref_1.student_id2 as c2, 
    ref_1.student_id3 as c3, 
    subq_0.c1 as c4, 
    ref_1.student_id3 as c5, 
    ref_2.xxxxxxxx as c6, 
    coalesce(ref_2.xxxxxxxx,
      ref_2.xxxxxxxx) as c7, 
    ref_1.student_id3 as c8, 
    subq_0.c1 as c9, 
    ref_2.student_id4 as c10, 
    VALUES
-- 939812550
(
      ref_2.xxxxxxxx) as c11, 
    ref_2.xxxxxxxx as c12, 
    ref_2.ttt as c13
  from 
    (select  
              ref_0.student_id2 as c0, 
              ref_0.student_id as c1
            from 
              students as ref_0
            where ((ref_0.student_id3 ||
-- 788682184
 null) 
                or (ref_0.student_id2 is NULL)) 
              and (ref_0.student_id3 &&
-- 540672475
 ref_0.student_id2)) as subq_0
        right join students as ref_1
        on (null &
-- 89640750
 (select xxxxxxxx from students3)
              )
      inner join students3 as ref_2
      on (ref_2.xxxxxxxx &&
-- 820262674
 ref_2.xxxxxxxx)
  where ref_2.ttt >
-- 503426866
 ref_2.xxxxxxxx), 

jennifer_1 AS (select  
    case when subq_1.c0 is not NULL then subq_1.c0 else subq_1.c0 end
       as c0, 
    subq_1.c0 as c1, 
    CHAR
-- 891411301
(
      case when (EXISTS (
            select  
                subq_1.c0 as c0
              from 
                students3 as ref_4
              where ref_4.xxxxxxxx =
-- 214552268
 ref_4.xxxxxxxx)) 
          or ((null <=
-- 1002708074
 (select xxxxxxxx from students3)
                ) 
            and (subq_1.c0 is NULL)) then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      (select ttt from students3)
        ) as c2, 
    cot
-- 40244895
(
      (select ttt from students3)
        ) as c3, 
    subq_1.c0 as c4
  from 
    (select  
          ref_3.student_id as c0
        from 
          students as ref_3
        where null LIKE
-- 256640967
 (select ttt from students3)
            ) as subq_1
  where (INSTR
-- 406900489
(
        (select xxxxxxxx from students3)
          ,
        subq_1.c0) ||
-- 2045156839
 subq_1.c0) 
    or ((case when null AND
-- 28602476
 (select xxxxxxxx from students3)
               then null else null end
           AND
-- 249814746
 subq_1.c0) 
      or (subq_1.c0 AND
-- 1681614270
 null))), 

jennifer_2 AS (select  
    nullif(ref_11.xxxxxxxx,
      null) as c0, 
    ref_11.student_id4 as c1, 
    subq_2.c0 as c2, 
    LAST_INSERT_ID
-- 426394421
(
      ref_9.student_id3) as c3, 
    ATAN2
-- 106047257
(
      ref_11.ttt,
      subq_2.c1) as c4, 
    ref_10.student_id4 as c5, 
    subq_2.c0 as c6
  from 
    (select  
            ref_5.ttt as c0, 
            ref_5.xxxxxxxx as c1
          from 
            students3 as ref_5
          where ref_5.ttt <>
-- 700450376
 ref_5.student_id4) as subq_2
      left join (select  
              ref_7.student_id3 as c0, 
              ref_7.student_id as c1, 
              ref_7.student_id3 as c2
            from 
              students3 as ref_6
                right join students as ref_7
                on ((1=1))
            where (1<>1)) as subq_3
        inner join students3 as ref_8
              right join students as ref_9
              on (ref_8.student_id4 = ref_9.student_id )
            inner join students3 as ref_10
            on (ref_8.ttt is not NULL)
          right join students3 as ref_11
          on (ref_8.xxxxxxxx is not NULL)
        on ((ref_11.xxxxxxxx is NULL) 
            or ((1=1)))
      on (subq_2.c1 = ref_10.xxxxxxxx )
  where ref_9.student_id <>
-- 1920954715
 ref_8.student_id4)
select  
    LEAST
-- 346580382
(
      ref_16.c2,
      ref_15.student_id) as c0, 
    ref_16.c1 as c1
  from 
    students as ref_12
          right join students as ref_13
            inner join jennifer_1 as ref_14
              right join students as ref_15
              on (ref_14.c1 = ref_15.student_id )
            on (ref_14.c2 OR
-- 389569690
 null)
          on ((select xxxxxxxx from students3)
                 <>
-- 1419392574
 (select ttt from students3)
                )
        inner join jennifer_0 as ref_16
        on (ref_16.c12 >
-- 863465660
 ref_16.c7)
      left join (select  
            18 as c0, 
            ref_17.ttt as c1
          from 
            students3 as ref_17
          where ref_17.ttt &
-- 1350009545
 ref_17.student_id4) as subq_4
      on ((select student_id4 from students3)
             ||
-- 1396097512
 33)
  where (ref_16.c12 %
-- 773607741
 ref_16.c11) 
    or (subq_4.c1 AND
-- 810787842
 ref_16.c12)
