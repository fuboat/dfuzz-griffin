WITH 
jennifer_0 AS (select  
    coalesce(ref_1.ttt,
      ref_1.ttt) as c0, 
    ref_4.ttt as c1, 
    ref_0.student_id4 as c2
  from 
    students3 as ref_0
          inner join students3 as ref_1
              inner join students as ref_2
              on (ref_1.xxxxxxxx /
-- 1875335928
 (select ttt from students3)
                    )
            inner join students as ref_3
            on (ref_3.student_id2 %
-- 412776091
 (select student_id4 from students3)
                  )
          on (ref_0.xxxxxxxx AND
-- 655858699
 ref_0.xxxxxxxx)
        inner join students3 as ref_4
        on ((1=1))
      inner join (select  
            (select student_id2 from students)
               as c0
          from 
            students as ref_5
          where ((null <
-- 496987743
 null) 
              or (ref_5.student_id2 is NULL)) 
            and (((select xxxxxxxx from students3)
                   <>
-- 1065103348
 (select xxxxxxxx from students3)
                  ) 
              and ((1=1)))) as subq_0
      on (ref_1.xxxxxxxx &
-- 2040651434
 ref_1.xxxxxxxx)
  where ref_0.ttt MOD
-- 1450956042
 ref_4.xxxxxxxx), 

jennifer_1 AS (select  
    ref_12.xxxxxxxx as c0
  from 
    students3 as ref_6
            left join students as ref_7
              inner join students3 as ref_8
              on (ref_7.student_id &&
-- 221558440
 ref_7.student_id3)
            on (ref_6.xxxxxxxx = ref_8.xxxxxxxx )
          inner join students3 as ref_9
          on (ref_8.ttt = ref_9.ttt )
        right join students3 as ref_10
            inner join students as ref_11
            on (((1=1)) 
                and (ref_10.student_id4 *
-- 1631518149
 ref_10.ttt))
          right join students3 as ref_12
          on (ref_12.ttt >=
-- 213801961
 ref_12.ttt)
        on (((1<>1)) 
            and (ref_9.ttt =
-- 1070575321
 ref_10.xxxxxxxx))
      right join students as ref_13
      on (ref_10.student_id4 = ref_13.student_id )
  where (ref_8.student_id4 <=
-- 705178736
 case when ref_6.ttt OR
-- 1874799051
 null then ref_9.ttt else ref_9.ttt end
        ) 
    and (((ref_6.xxxxxxxx <
-- 1285228804
 ref_8.student_id4) 
        or (98 is not NULL)) 
      and ((1=1)))), 

jennifer_2 AS (select  
    ref_15.student_id4 as c0, 
    subq_1.c3 as c1, 
    ref_15.student_id4 as c2, 
    nullif(ref_15.xxxxxxxx,
      case when subq_1.c17 ^
-- 1858504292
 concat
-- 950038936
(
            subq_1.c10) then ref_15.xxxxxxxx else ref_15.xxxxxxxx end
        ) as c3
  from 
    (select  
            ref_14.ttt as c0, 
            ref_14.student_id4 as c1, 
            ref_14.student_id4 as c2, 
            ref_14.xxxxxxxx as c3, 
            ref_14.student_id4 as c4, 
            ref_14.student_id4 as c5, 
            ref_14.xxxxxxxx as c6, 
            ref_14.student_id4 as c7, 
            ref_14.ttt as c8, 
            ref_14.student_id4 as c9, 
            ref_14.student_id4 as c10, 
            (select student_id4 from students3)
               as c11, 
            38 as c12, 
            ref_14.ttt as c13, 
            ref_14.student_id4 as c14, 
            ref_14.student_id4 as c15, 
            (select student_id from students)
               as c16, 
            ref_14.student_id4 as c17, 
            ref_14.student_id4 as c18, 
            ref_14.student_id4 as c19, 
            18 as c20, 
            ref_14.xxxxxxxx as c21
          from 
            students3 as ref_14
          where (ref_14.ttt <>
-- 1642548899
 ref_14.xxxxxxxx) 
            or (ref_14.ttt |
-- 1894519218
 ref_14.xxxxxxxx)) as subq_1
      inner join students3 as ref_15
      on (ref_15.ttt OR
-- 1874799051
 subq_1.c3)
  where ref_15.ttt LIKE
-- 1144522535
 subq_1.c3)
select  
    (select ttt from students3)
       as c0, 
    subq_2.c0 as c1, 
    subq_3.c1 as c2
  from 
    (select  
            ref_17.c2 as c0
          from 
            students3 as ref_16
              left join jennifer_2 as ref_17
              on ((ref_17.c1 LIKE
-- 1503885238
 ref_16.ttt) 
                  or (ref_17.c0 is NULL))
          where ref_16.ttt &&
-- 1892066601
 ref_16.ttt) as subq_2
      left join (select  
            ref_18.c1 as c0, 
            ref_18.c0 as c1, 
            ref_20.student_id3 as c2, 
            ref_18.c1 as c3
          from 
            jennifer_0 as ref_18
                inner join students3 as ref_19
                on (ref_18.c1 = ref_19.ttt )
              right join students as ref_20
              on (ref_19.student_id4 =
-- 846811127
 ref_19.xxxxxxxx)
          where EXISTS (
            select  
                ref_20.student_id3 as c0
              from 
                jennifer_2 as ref_21
              where ((ref_21.c3 LIKE
-- 389040743
 ref_21.c3) 
                  and (ref_20.student_id &&
-- 221558440
 ref_21.c0)) 
                or ((ref_19.ttt is NULL) 
                  and (ref_19.student_id4 is not NULL)))) as subq_3
      on ((1<>1))
  where (VALUES
-- 925357509
(
        subq_3.c0) |
-- 1344593499
 subq_3.c1) 
    and (case when (select xxxxxxxx from students3)
             %
-- 1100661313
 null then subq_3.c2 else subq_3.c2 end
         /
-- 1884661237
 55)
