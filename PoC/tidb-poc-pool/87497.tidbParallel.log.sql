WITH 
jennifer_0 AS (select  
    (select student_id3 from students)
       as c0
  from 
    (select  
          ref_1.ttt as c0, 
          ref_1.xxxxxxxx as c1, 
          ref_0.student_id3 as c2, 
          ref_1.student_id4 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id2 as c7, 
          ref_1.xxxxxxxx as c8
        from 
          students as ref_0
            left join students3 as ref_1
            on (ref_0.student_id = ref_1.student_id4 )
        where ref_0.student_id is not NULL) as subq_0
  where ((subq_0.c0 XOR
-- 858012058
 subq_0.c7) 
      and (subq_0.c5 is not NULL)) 
    or (subq_0.c7 LIKE
-- 959208337
 (select ttt from students3)
        )), 

jennifer_1 AS (select  
    ref_4.student_id4 as c0, 
    (select ttt from students3)
       as c1, 
    ref_6.student_id2 as c2, 
    ref_6.student_id2 as c3, 
    JSON_OBJECT
-- 20368890
(
      ref_2.ttt,
      ref_5.student_id) as c4, 
    ref_10.student_id2 as c5, 
    ref_2.ttt as c6, 
    ref_2.student_id4 as c7, 
    ref_6.student_id3 as c8, 
    ref_8.ttt as c9, 
    ref_6.student_id as c10, 
    ref_3.student_id4 as c11, 
    ref_11.xxxxxxxx as c12, 
    STRCMP
-- 506186597
(
      ref_8.ttt,
      null) as c13, 
    44 as c14, 
    ref_10.student_id3 as c15, 
    ref_9.student_id2 as c16, 
    ref_4.ttt as c17, 
    ref_11.student_id4 as c18, 
    ref_3.ttt as c19, 
    ref_8.student_id4 as c20, 
    ref_8.xxxxxxxx as c21, 
    coalesce(ref_10.student_id,
      ref_9.student_id2) as c22, 
    ref_6.student_id as c23
  from 
    students3 as ref_2
              inner join students3 as ref_3
              on ((1<>1))
            inner join students3 as ref_4
              right join students as ref_5
                right join students as ref_6
                on (EXISTS (
                    select  
                        ref_6.student_id3 as c0, 
                        ref_6.student_id3 as c1, 
                        ref_6.student_id as c2
                      from 
                        students3 as ref_7
                      where (1<>1)))
              on (((select student_id from students)
                       is NULL) 
                  and (ref_4.xxxxxxxx ^
-- 1720746506
 ref_6.student_id))
            on (ref_6.student_id3 is not NULL)
          left join students3 as ref_8
          on (ref_2.ttt !=
-- 1971428778
 ref_3.xxxxxxxx)
        right join students as ref_9
        on ((1=1))
      left join students as ref_10
        inner join students3 as ref_11
        on (ref_10.student_id2 is NULL)
      on (ref_4.xxxxxxxx *
-- 714105577
 ref_8.ttt)
  where ref_11.ttt <
-- 1642158685
 ref_9.student_id3), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1
  from 
    (select  
          ref_12.student_id3 as c0
        from 
          students as ref_12
        where ref_12.student_id2 is NULL) as subq_1
  where ((1=1)) 
    or (AES_ENCRYPT
-- 281065654
(
        coalesce(null,
          null),
        null) OR
-- 470460649
 case when case when (subq_1.c0 %
-- 788193961
 subq_1.c0) 
              or (subq_1.c0 is NULL) then (select ttt from students3)
               else (select ttt from students3)
               end
             ^
-- 1537113991
 subq_1.c0 then null else null end
        ))
select  
    69 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2, 
    subq_2.c0 as c3, 
    coalesce(49,
      coalesce(case when (subq_2.c0 is NULL) 
            and (subq_2.c0 %
-- 223519192
 (select xxxxxxxx from students3)
                ) then 30 else 30 end
          ,
        (select student_id from students)
          )) as c4, 
    subq_2.c0 as c5, 
    subq_2.c0 as c6, 
    subq_2.c0 as c7, 
    COALESCE
-- 176827286
(
      (select student_id from students)
        ,
      YEARWEEK
-- 1595859505
(
        subq_2.c0,
        45)) as c8, 
    subq_2.c0 as c9, 
    subq_2.c0 as c10, 
    nullif(subq_2.c0,
      subq_2.c0) as c11, 
    subq_2.c0 as c12, 
    subq_2.c0 as c13, 
    subq_2.c0 as c14, 
    subq_2.c0 as c15, 
    subq_2.c0 as c16, 
    subq_2.c0 as c17, 
    subq_2.c0 as c18, 
    coalesce(65,
      AES_ENCRYPT
-- 220238086
(
        case when ((select ttt from students3)
                 <>
-- 1723237261
 (select xxxxxxxx from students3)
                ) 
            or (subq_2.c0 !=
-- 1971428778
 (select xxxxxxxx from students3)
                ) then 67 else 67 end
          ,
        16)) as c19, 
    (select student_id4 from students3)
       as c20, 
    (select student_id2 from students)
       as c21, 
    subq_2.c0 as c22, 
    subq_2.c0 as c23, 
    case when subq_2.c0 is NULL then subq_2.c0 else subq_2.c0 end
       as c24, 
    subq_2.c0 as c25
  from 
    (select  
          VALUES
-- 799617071
(
            ref_13.c2) as c0
        from 
          jennifer_1 as ref_13
        where ref_13.c13 %
-- 547305418
 ref_13.c21) as subq_2
  where coalesce(case when subq_2.c0 is NULL then null else null end
        ,
      ASCII
-- 510597728
(
        coalesce((select student_id from students)
            ,
          (select student_id4 from students3)
            ))) ^
-- 1720746506
 94
