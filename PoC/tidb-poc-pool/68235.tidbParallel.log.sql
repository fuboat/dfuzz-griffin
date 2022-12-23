WITH 
jennifer_0 AS (select  
    ref_12.student_id4 as c0, 
    ref_4.student_id4 as c1, 
    ref_2.student_id2 as c2
  from 
    students as ref_0
            inner join students as ref_1
            on (((select ttt from students3)
                     &
-- 1477171087
 null) 
                and (null !=
-- 1804289383
 (select ttt from students3)
                    ))
          inner join students as ref_2
          on (((((null %
-- 608413784
 (select xxxxxxxx from students3)
                        ) 
                    and (ref_2.student_id is not NULL)) 
                  or (ref_0.student_id2 AND
-- 1545032460
 null)) 
                and ((ref_2.student_id2 is not NULL) 
                  and (null &
-- 1477171087
 (select xxxxxxxx from students3)
                      ))) 
              and (ref_2.student_id >=
-- 653448036
 (select ttt from students3)
                  ))
        left join students3 as ref_3
            left join students3 as ref_4
            on (ref_3.ttt LIKE
-- 1380171692
 ref_3.student_id4)
          inner join (select  
                43 as c0, 
                ref_5.student_id3 as c1, 
                ref_5.student_id3 as c2, 
                ref_5.student_id3 as c3, 
                ref_5.student_id2 as c4, 
                (select student_id from students)
                   as c5, 
                ref_5.student_id as c6, 
                (select student_id4 from students3)
                   as c7, 
                ref_5.student_id2 as c8, 
                ref_5.student_id3 as c9, 
                ref_5.student_id2 as c10, 
                ref_5.student_id3 as c11, 
                ref_5.student_id as c12
              from 
                students as ref_5
              where ref_5.student_id3 >=
-- 1309383303
 ref_5.student_id) as subq_0
          on (ref_4.student_id4 = subq_0.c0 )
        on (subq_0.c7 >
-- 292218004
 ref_4.ttt)
      inner join (select  
              ref_6.student_id as c0, 
              (select student_id from students)
                 as c1, 
              ref_6.student_id3 as c2
            from 
              students as ref_6
                right join students as ref_7
                on ((1<>1))
            where (((select student_id from students)
                     ||
-- 1464415775
 null) 
                or ((1=1))) 
              and ((1<>1))) as subq_1
        right join (select  
                ref_8.student_id2 as c0, 
                ref_8.student_id as c1, 
                (select student_id4 from students3)
                   as c2, 
                ref_8.student_id as c3
              from 
                students as ref_8
                  inner join students3 as ref_9
                  on (EXISTS (
                      select  
                          ref_9.ttt as c0
                        from 
                          students as ref_10
                        where (1<>1)))
              where EXISTS (
                select distinct 
                    ref_9.student_id4 as c0, 
                    (select ttt from students3)
                       as c1
                  from 
                    students as ref_11
                  where ref_9.ttt LIKE
-- 1543755629
 ref_9.xxxxxxxx)) as subq_2
          left join students3 as ref_12
          on (ref_12.xxxxxxxx <
-- 889023311
 ref_12.xxxxxxxx)
        on (subq_1.c2 = ref_12.student_id4 )
      on ((ref_12.xxxxxxxx *
-- 2142757034
 ref_3.ttt) 
          or (subq_2.c1 is not NULL))
  where ref_12.xxxxxxxx &&
-- 1255179497
 ref_4.ttt), 

jennifer_1 AS (select  
    subq_3.c0 as c0, 
    case when case when subq_3.c2 is NULL then (select ttt from students3)
             else (select ttt from students3)
             end
           MOD
-- 1450956042
 null then subq_3.c4 else subq_3.c4 end
       as c1, 
    subq_3.c4 as c2
  from 
    (select  
          ref_13.student_id2 as c0, 
          ref_13.student_id3 as c1, 
          ref_13.student_id2 as c2, 
          ref_13.student_id2 as c3, 
          ref_13.student_id as c4
        from 
          students as ref_13
        where (select ttt from students3)
             ||
-- 1124311574
 null) as subq_3
  where null AND
-- 1739000681
 case when subq_3.c3 LIKE
-- 12260289
 COS
-- 858829294
(
          (select xxxxxxxx from students3)
            ) then IFNULL
-- 284327308
(
        subq_3.c0,
        (select xxxxxxxx from students3)
          ) else IFNULL
-- 284327308
(
        subq_3.c0,
        (select xxxxxxxx from students3)
          ) end
      )
select  
    ref_24.xxxxxxxx as c0, 
    SEC_TO_TIME
-- 1250016323
(
      ref_15.c0) as c1
  from 
    jennifer_0 as ref_14
        left join jennifer_1 as ref_15
                inner join students as ref_16
                on ((ref_15.c0 ||
-- 1464415775
 (select xxxxxxxx from students3)
                        ) 
                    and (null ^
-- 1655035325
 (select ttt from students3)
                        ))
              right join students as ref_17
              on (ref_16.student_id2 = ref_17.student_id )
            left join jennifer_0 as ref_18
                left join students as ref_19
                on ((1=1))
              inner join students3 as ref_20
              on (ref_18.c1 = ref_20.student_id4 )
            on (ref_17.student_id2 = ref_18.c0 )
          inner join jennifer_1 as ref_21
                left join jennifer_1 as ref_22
                on (ref_21.c1 = ref_22.c0 )
              inner join jennifer_1 as ref_23
              on ((ref_23.c1 =
-- 719346228
 null) 
                  and (ref_21.c2 is NULL))
            inner join students3 as ref_24
                inner join students as ref_25
                on (ref_25.student_id3 &
-- 1411549676
 ref_24.xxxxxxxx)
              inner join students as ref_26
              on ((1<>1))
            on (ref_22.c2 <
-- 1012502954
 ref_24.ttt)
          on (ref_16.student_id2 MOD
-- 1717226057
 ref_21.c1)
        on (ref_24.ttt <>
-- 1967681095
 null)
      right join (select  
            97 as c0, 
            ref_27.ttt as c1
          from 
            students3 as ref_27
          where ref_27.student_id4 &&
-- 2114738097
 ref_27.student_id4) as subq_4
      on (ref_20.xxxxxxxx =
-- 195740084
 ref_20.ttt)
  where (VALUES
-- 2086888837
(
        ref_24.xxxxxxxx) >
-- 1520223205
 subq_4.c1) 
    or ((subq_4.c1 *
-- 378409503
 subq_4.c1) 
      or (ref_20.student_id4 is not NULL))
