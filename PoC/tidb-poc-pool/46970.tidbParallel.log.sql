WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    case when subq_0.c1 <>
-- 1502023415
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
       as c1, 
    case when (((1<>1)) 
          or (ref_3.ttt |
-- 169916240
 ref_3.ttt)) 
        and ((ref_3.ttt <>
-- 1411681975
 ref_3.ttt) 
          and (EXISTS (
            select  
                subq_0.c0 as c0, 
                subq_0.c0 as c1, 
                subq_0.c1 as c2, 
                ref_3.ttt as c3, 
                ref_3.student_id4 as c4, 
                subq_0.c1 as c5
              from 
                students3 as ref_4
              where subq_0.c0 AND
-- 156046341
 ref_4.student_id4))) then subq_0.c1 else subq_0.c1 end
       as c2
  from 
    (select  
            ref_2.student_id4 as c0, 
            ref_1.xxxxxxxx as c1
          from 
            students3 as ref_0
              inner join students3 as ref_1
                inner join students3 as ref_2
                on (ref_2.ttt <=
-- 1230886687
 ref_1.student_id4)
              on (ref_2.student_id4 &
-- 1755644008
 ref_2.xxxxxxxx)
          where ref_2.student_id4 >
-- 328958449
 ref_0.xxxxxxxx) as subq_0
      inner join students3 as ref_3
      on (ref_3.ttt *
-- 1692812949
 ref_3.student_id4)
  where ref_3.student_id4 %
-- 1021918746
 case when (ref_3.xxxxxxxx XOR
-- 991156615
 ref_3.student_id4) 
        or (subq_0.c0 *
-- 562824495
 ref_3.student_id4) then ref_3.ttt else ref_3.ttt end
      ), 

jennifer_1 AS (select  
    coalesce(47,
      nullif(subq_1.c17,
        subq_1.c17)) as c0
  from 
    (select  
          round
-- 1676670814
(
            ref_5.student_id) as c0, 
          ref_5.student_id3 as c1, 
          ref_5.student_id3 as c2, 
          ref_5.student_id as c3, 
          ref_5.student_id2 as c4, 
          ref_5.student_id as c5, 
          ref_5.student_id3 as c6, 
          ref_5.student_id3 as c7, 
          ref_5.student_id as c8, 
          ref_5.student_id as c9, 
          ref_5.student_id3 as c10, 
          ref_5.student_id3 as c11, 
          ref_5.student_id2 as c12, 
          ref_5.student_id as c13, 
          ref_5.student_id3 as c14, 
          ref_5.student_id2 as c15, 
          (select student_id3 from students)
             as c16, 
          ref_5.student_id as c17
        from 
          students as ref_5
        where (select student_id4 from students3)
             &
-- 1939309556
 CRC32
-- 1578556917
(
            (select ttt from students3)
              )) as subq_1
  where ((1=1)) 
    or ((null MOD
-- 1682613748
 subq_1.c0) 
      and ((subq_1.c14 <
-- 1364666764
 subq_1.c0) 
        or (null LIKE
-- 527271028
 subq_1.c7)))), 

jennifer_2 AS (select  
    ref_6.student_id as c0, 
    3 as c1, 
    ref_6.student_id3 as c2, 
    ref_6.student_id as c3, 
    ref_6.student_id3 as c4, 
    ref_6.student_id as c5, 
    ref_6.student_id3 as c6, 
    ref_6.student_id as c7, 
    ref_6.student_id3 as c8, 
    nullif(ref_6.student_id,
      ref_6.student_id3) as c9, 
    ref_6.student_id3 as c10, 
    ref_6.student_id as c11, 
    ref_6.student_id3 as c12, 
    ref_6.student_id as c13, 
    case when POW
-- 1819663249
(
          null,
          (select ttt from students3)
            ) XOR
-- 1145336947
 case when (1=1) then 68 else 68 end
           then ref_6.student_id else ref_6.student_id end
       as c14, 
    ref_6.student_id as c15, 
    ref_6.student_id3 as c16, 
    ref_6.student_id as c17, 
    ref_6.student_id3 as c18, 
    ref_6.student_id as c19, 
    case when (1<>1) then ref_6.student_id2 else ref_6.student_id2 end
       as c20, 
    ref_6.student_id as c21, 
    ref_6.student_id as c22, 
    ref_6.student_id as c23, 
    ref_6.student_id3 as c24, 
    (select student_id from students)
       as c25
  from 
    students as ref_6
  where (YEARWEEK
-- 1229538274
(
        nullif(null,
          null)) %
-- 384810947
 COALESCE
-- 733781810
(
        null,
        ref_6.student_id2)) 
    or ((select xxxxxxxx from students3)
         !=
-- 139863078
 ref_6.student_id2)), 

jennifer_3 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    case when ((subq_2.c0 is not NULL) 
          or (subq_2.c0 is NULL)) 
        or ((subq_2.c0 =
-- 1406067367
 (select ttt from students3)
              ) 
          or (((select xxxxxxxx from students3)
                 >
-- 738919447
 (select ttt from students3)
                ) 
            or ((subq_2.c0 *
-- 65767522
 (select xxxxxxxx from students3)
                  ) 
              or (subq_2.c0 ^
-- 730268714
 (select ttt from students3)
                  )))) then subq_2.c0 else subq_2.c0 end
       as c2, 
    subq_2.c0 as c3, 
    subq_2.c0 as c4
  from 
    (select  
          ref_7.student_id2 as c0
        from 
          students as ref_7
        where (EXISTS (
            select  
                ref_8.student_id4 as c0, 
                ref_7.student_id3 as c1, 
                ref_7.student_id3 as c2, 
                ref_8.xxxxxxxx as c3, 
                ref_8.ttt as c4, 
                ref_7.student_id2 as c5, 
                ref_7.student_id2 as c6, 
                ref_8.xxxxxxxx as c7
              from 
                students3 as ref_8
              where ref_8.ttt <
-- 880210192
 ref_8.ttt)) 
          and (null >=
-- 1209026776
 ref_7.student_id)) as subq_2
  where case when subq_2.c0 is not NULL then subq_2.c0 else subq_2.c0 end
       is NULL), 

jennifer_4 AS (select  
    2 as c0, 
    ref_9.student_id as c1, 
    ref_9.student_id3 as c2, 
    ref_9.student_id3 as c3, 
    ref_9.student_id3 as c4, 
    ref_9.student_id2 as c5, 
    ref_9.student_id as c6, 
    ref_9.student_id as c7, 
    ref_9.student_id2 as c8, 
    ref_9.student_id3 as c9, 
    ref_9.student_id2 as c10, 
    89 as c11, 
    ref_9.student_id2 as c12, 
    41 as c13, 
    case when coalesce(null,
          (select ttt from students3)
            ) ||
-- 87184889
 ref_9.student_id3 then ref_9.student_id3 else ref_9.student_id3 end
       as c14, 
    4 as c15, 
    (select xxxxxxxx from students3)
       as c16
  from 
    students as ref_9
  where (ref_9.student_id3 is NULL) 
    and (case when ref_9.student_id2 is NULL then ref_9.student_id3 else ref_9.student_id3 end
         >
-- 4775113
 (select ttt from students3)
        )), 

jennifer_5 AS (select  
    ref_10.student_id as c0, 
    subq_3.c0 as c1, 
    subq_3.c1 as c2
  from 
    students as ref_10
      inner join (select  
            ref_13.student_id3 as c0, 
            ref_13.student_id3 as c1
          from 
            students3 as ref_11
              left join students3 as ref_12
                left join students as ref_13
                on (EXISTS (
                    select  
                        ref_14.student_id4 as c0, 
                        ref_12.ttt as c1, 
                        ref_14.ttt as c2, 
                        ref_12.ttt as c3, 
                        ref_14.student_id4 as c4, 
                        ref_13.student_id2 as c5
                      from 
                        students3 as ref_14
                      where ref_14.ttt is NULL))
              on (ref_11.ttt <>
-- 1411681975
 ref_11.ttt)
          where ref_13.student_id LIKE
-- 1067604223
 ref_12.xxxxxxxx) as subq_3
      on (ref_10.student_id3 =
-- 1827462271
 null)
  where subq_3.c1 is not NULL), 

jennifer_6 AS (select  
    coalesce(ref_15.ttt,
      nullif(ref_16.ttt,
        ref_18.ttt)) as c0, 
    ref_20.ttt as c1, 
    ref_17.student_id2 as c2
  from 
    students3 as ref_15
            left join students3 as ref_16
            on ((ref_16.ttt ^
-- 657994585
 ref_15.xxxxxxxx) 
                and (ref_16.xxxxxxxx MOD
-- 815859315
 (select ttt from students3)
                    ))
          left join students as ref_17
            inner join students3 as ref_18
            on (((1<>1)) 
                and (ref_18.student_id4 MOD
-- 1146162141
 ref_18.xxxxxxxx))
          on (ref_18.ttt AND
-- 1870912643
 ref_16.xxxxxxxx)
        inner join students as ref_19
        on ((1=1))
      left join students3 as ref_20
      on (ref_17.student_id3 is NULL)
  where ref_20.xxxxxxxx OR
-- 2134627803
 ref_18.xxxxxxxx), 

jennifer_7 AS (select  
    subq_4.c0 as c0, 
    coalesce(subq_4.c1,
      subq_4.c1) as c1, 
    subq_4.c1 as c2, 
    RADIANS
-- 294162051
(
      subq_4.c0) as c3
  from 
    (select  
          ref_21.student_id2 as c0, 
          ref_21.student_id2 as c1, 
          ref_21.student_id3 as c2, 
          ref_21.student_id3 as c3
        from 
          students as ref_21
        where ref_21.student_id <>
-- 156275812
 (select student_id4 from students3)
            ) as subq_4
  where subq_4.c1 LIKE
-- 1729887057
 null), 

jennifer_8 AS (select  
    ref_24.student_id4 as c0, 
    subq_5.c0 as c1, 
    subq_5.c4 as c2
  from 
    (select  
            ref_23.ttt as c0, 
            ref_22.student_id4 as c1, 
            ref_23.student_id4 as c2, 
            ref_22.ttt as c3, 
            86 as c4, 
            ref_23.student_id4 as c5, 
            ref_23.xxxxxxxx as c6, 
            ref_22.xxxxxxxx as c7, 
            ref_22.xxxxxxxx as c8, 
            ref_23.xxxxxxxx as c9, 
            ref_22.student_id4 as c10, 
            ref_23.xxxxxxxx as c11, 
            (select ttt from students3)
               as c12, 
            ref_23.student_id4 as c13, 
            ref_23.student_id4 as c14
          from 
            students3 as ref_22
              inner join students3 as ref_23
              on ((ref_23.ttt is not NULL) 
                  or ((ref_23.xxxxxxxx &
-- 200600487
 ref_22.xxxxxxxx) 
                    and (ref_22.xxxxxxxx =
-- 130901632
 ref_23.student_id4)))
          where ref_22.xxxxxxxx &
-- 414930983
 ref_23.student_id4) as subq_5
      right join students3 as ref_24
      on (subq_5.c13 ||
-- 1142577956
 subq_5.c10)
  where (((((subq_5.c3 &
-- 258493785
 subq_5.c3) 
            or (subq_5.c11 OR
-- 322232273
 subq_5.c2)) 
          or (ref_24.ttt *
-- 957893884
 subq_5.c12)) 
        and (ref_24.ttt is NULL)) 
      or (EXISTS (
        select  
            ref_27.student_id4 as c0, 
            ref_24.xxxxxxxx as c1, 
            (select ttt from students3)
               as c2, 
            89 as c3, 
            ref_27.xxxxxxxx as c4, 
            ref_25.student_id as c5, 
            ref_28.xxxxxxxx as c6, 
            subq_5.c3 as c7, 
            ref_24.student_id4 as c8, 
            ref_25.student_id3 as c9, 
            subq_5.c1 as c10, 
            subq_5.c13 as c11, 
            ref_25.student_id3 as c12, 
            ref_27.xxxxxxxx as c13, 
            ref_29.ttt as c14
          from 
            students as ref_25
                left join students as ref_26
                on ((subq_5.c12 *
-- 2005525173
 subq_5.c6) 
                    or (subq_5.c0 *
-- 957893884
 subq_5.c3))
              inner join students3 as ref_27
                right join students3 as ref_28
                  inner join students3 as ref_29
                  on ((1<>1))
                on ((select student_id4 from students3)
                       *
-- 65767522
 (select xxxxxxxx from students3)
                      )
              on (ref_27.xxxxxxxx /
-- 914576914
 ref_27.ttt)
          where (select student_id4 from students3)
               &
-- 140921664
 subq_5.c5))) 
    or (ref_24.student_id4 is not NULL))
select distinct 
    ref_30.c2 as c0, 
    ref_30.c0 as c1
  from 
    jennifer_6 as ref_30
  where case when ref_30.c2 &&
-- 1653005979
 VALUES
-- 1650184072
(
          ref_30.c2) then ref_30.c0 else ref_30.c0 end
       <>
-- 17170620
 coalesce(case when (1=1) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      case when (select student_id from students)
             AND
-- 1119129706
 ref_30.c1 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        )
