WITH 
jennifer_0 AS (select  
    ref_0.student_id3 as c0, 
    case when case when null LIKE
-- 1589475794
 59 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           >=
-- 1180287895
 (select xxxxxxxx from students3)
           then 37 else 37 end
       as c1, 
    ref_0.student_id2 as c2, 
    ref_0.student_id3 as c3, 
    ref_0.student_id as c4, 
    ref_0.student_id as c5, 
    ref_0.student_id2 as c6, 
    ref_0.student_id2 as c7
  from 
    students as ref_0
  where null =
-- 2062468989
 ref_0.student_id3), 

jennifer_1 AS (select  
    subq_0.c3 as c0, 
    subq_0.c2 as c1, 
    subq_0.c5 as c2
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id3 as c1, 
          ref_3.student_id3 as c2, 
          ref_1.student_id3 as c3, 
          ref_1.student_id2 as c4, 
          ref_2.student_id4 as c5, 
          ref_4.student_id4 as c6, 
          ref_3.student_id as c7, 
          (select student_id3 from students)
             as c8
        from 
          students as ref_1
            inner join students3 as ref_2
                left join students as ref_3
                on (ref_2.ttt OR
-- 1923951713
 ref_3.student_id)
              inner join students3 as ref_4
              on (((ref_3.student_id3 is NULL) 
                    and (ref_4.student_id4 is NULL)) 
                  or ((1=1)))
            on ((ref_2.ttt &
-- 1250413481
 ref_4.ttt) 
                or (ref_3.student_id2 OR
-- 1755649752
 ref_2.ttt))
        where (ref_2.ttt LIKE
-- 447133447
 ref_4.xxxxxxxx) 
          and ((ref_4.xxxxxxxx %
-- 1062490223
 ref_2.ttt) 
            or (null ^
-- 287218572
 ref_4.xxxxxxxx))) as subq_0
  where case when ((1=1)) 
        and ((1=1)) then null else null end
       AND
-- 602188113
 subq_0.c7), 

jennifer_2 AS (select  
    nullif(ref_15.student_id2,
      case when ((ref_19.xxxxxxxx ^
-- 374902204
 ref_9.student_id4) 
            and ((ref_15.student_id2 |
-- 956188387
 ref_15.student_id3) 
              and (ref_13.xxxxxxxx <=
-- 1489665487
 ref_22.xxxxxxxx))) 
          or (ref_20.ttt <=
-- 2143491591
 ref_6.student_id2) then ref_11.student_id4 else ref_11.student_id4 end
        ) as c0, 
    ref_8.student_id3 as c1, 
    (select student_id2 from students)
       as c2
  from 
    students as ref_5
            inner join students as ref_6
              left join students as ref_7
                inner join students as ref_8
                on (ref_7.student_id2 = ref_8.student_id )
              on (ref_6.student_id = ref_8.student_id )
            on ((select ttt from students3)
                   AND
-- 602188113
 ref_6.student_id2)
          inner join students3 as ref_9
            right join students as ref_10
                right join students3 as ref_11
                on ((null ^
-- 897527544
 ref_11.ttt) 
                    or (ref_11.xxxxxxxx OR
-- 1434569908
 65))
              right join students3 as ref_12
              on (ref_12.xxxxxxxx AND
-- 1217745659
 ref_11.xxxxxxxx)
            on ((((ref_12.ttt >
-- 897347940
 ref_9.xxxxxxxx) 
                    and ((1<>1))) 
                  or ((1=1))) 
                or ((1<>1)))
          on (ref_12.xxxxxxxx &
-- 716510225
 ref_9.ttt)
        left join students3 as ref_13
              right join students as ref_14
              on (ref_13.student_id4 = ref_14.student_id )
            right join students as ref_15
            on (ref_14.student_id2 |
-- 421268318
 ref_13.ttt)
          inner join students as ref_16
                right join students as ref_17
                on (EXISTS (
                    select  
                        (select xxxxxxxx from students3)
                           as c0, 
                        ref_17.student_id2 as c1, 
                        36 as c2, 
                        ref_16.student_id as c3, 
                        ref_18.student_id3 as c4, 
                        ref_18.student_id2 as c5
                      from 
                        students as ref_18
                      where (select xxxxxxxx from students3)
                           ^
-- 1482070158
 null))
              inner join students3 as ref_19
              on (ref_19.student_id4 >
-- 729266805
 ref_19.xxxxxxxx)
            right join students3 as ref_20
            on ((ref_20.student_id4 /
-- 2011134716
 null) 
                and (ref_17.student_id &&
-- 1651559901
 ref_19.ttt))
          on ((EXISTS (
                select  
                    ref_21.student_id3 as c0, 
                    ref_21.student_id as c1, 
                    ref_13.student_id4 as c2, 
                    ref_17.student_id3 as c3, 
                    ref_14.student_id as c4, 
                    ref_13.ttt as c5, 
                    ref_17.student_id as c6, 
                    (select ttt from students3)
                       as c7, 
                    ref_21.student_id2 as c8
                  from 
                    students as ref_21
                  where (1<>1))) 
              and (ref_19.xxxxxxxx is not NULL))
        on ((ref_15.student_id OR
-- 1795272062
 ref_20.xxxxxxxx) 
            or (((select student_id from students)
                   OR
-- 1755649752
 ref_9.ttt) 
              or (ref_12.ttt <>
-- 395213736
 ref_19.xxxxxxxx)))
      inner join students3 as ref_22
        left join (select  
              ref_23.student_id as c0
            from 
              students as ref_23
                inner join students3 as ref_24
                on (ref_24.xxxxxxxx <>
-- 375020955
 ref_24.student_id4)
            where (ref_24.xxxxxxxx MOD
-- 157734505
 ref_24.ttt) 
              or (((select ttt from students3)
                     is not NULL) 
                and (ref_23.student_id3 XOR
-- 2074518912
 ref_24.ttt))) as subq_1
        on ((ref_22.ttt AND
-- 602188113
 subq_1.c0) 
            or (subq_1.c0 <
-- 1067002429
 ref_22.xxxxxxxx))
      on (((ref_13.ttt is NULL) 
            or (ref_20.xxxxxxxx is not NULL)) 
          and ((select ttt from students3)
               %
-- 724997102
 ref_19.xxxxxxxx))
  where ref_19.ttt MOD
-- 301275405
 ref_6.student_id3), 

jennifer_3 AS (select  
    subq_2.c0 as c0, 
    subq_2.c1 as c1
  from 
    (select  
          ref_25.student_id4 as c0, 
          ref_25.ttt as c1
        from 
          students3 as ref_25
        where (select xxxxxxxx from students3)
             *
-- 993799694
 ref_25.xxxxxxxx) as subq_2
  where coalesce(subq_2.c0,
      68) |
-- 956188387
 subq_2.c0), 

jennifer_4 AS (select  
    subq_3.c3 as c0, 
    FIELD
-- 812082060
(
      subq_3.c4,
      subq_3.c4) as c1, 
    subq_3.c2 as c2, 
    57 as c3, 
    subq_3.c5 as c4, 
    case when (select xxxxxxxx from students3)
           LIKE
-- 611105821
 (select xxxxxxxx from students3)
           then subq_3.c5 else subq_3.c5 end
       as c5, 
    subq_3.c1 as c6, 
    subq_3.c2 as c7, 
    subq_3.c1 as c8, 
    subq_3.c2 as c9, 
    subq_3.c2 as c10, 
    subq_3.c2 as c11, 
    LOCATE
-- 447090501
(
      subq_3.c2,
      null) as c12, 
    subq_3.c3 as c13, 
    subq_3.c2 as c14, 
    subq_3.c1 as c15, 
    subq_3.c2 as c16, 
    subq_3.c1 as c17
  from 
    (select  
          ref_26.student_id4 as c0, 
          ref_26.ttt as c1, 
          ref_26.ttt as c2, 
          ref_26.student_id4 as c3, 
          38 as c4, 
          ref_26.student_id4 as c5
        from 
          students3 as ref_26
        where (select ttt from students3)
             AND
-- 450905597
 ref_26.xxxxxxxx) as subq_3
  where case when (subq_3.c1 XOR
-- 1129656473
 (select xxxxxxxx from students3)
            ) 
        and (subq_3.c5 AND
-- 1493584485
 subq_3.c0) then subq_3.c5 else subq_3.c5 end
       is not NULL), 

jennifer_5 AS (select  
    subq_4.c1 as c0, 
    subq_4.c0 as c1, 
    subq_4.c2 as c2, 
    subq_4.c2 as c3, 
    subq_4.c0 as c4, 
    (select ttt from students3)
       as c5, 
    subq_4.c0 as c6, 
    17 as c7, 
    subq_4.c2 as c8, 
    subq_4.c1 as c9, 
    subq_4.c1 as c10, 
    subq_4.c0 as c11, 
    subq_4.c1 as c12
  from 
    (select  
          ref_27.student_id as c0, 
          ref_27.student_id3 as c1, 
          ref_27.student_id3 as c2
        from 
          students as ref_27
        where EXISTS (
          select distinct 
              48 as c0, 
              (select student_id3 from students)
                 as c1, 
              88 as c2, 
              ref_27.student_id as c3, 
              ref_28.student_id3 as c4, 
              19 as c5, 
              ref_27.student_id as c6
            from 
              students as ref_28
            where ref_27.student_id2 is not NULL)) as subq_4
  where (subq_4.c0 AND
-- 49003117
 case when (subq_4.c2 AND
-- 1493584485
 5) 
          or ((select ttt from students3)
               =
-- 863465660
 (select ttt from students3)
              ) then GREATEST
-- 993684691
(
          null,
          (select ttt from students3)
            ) else GREATEST
-- 993684691
(
          null,
          (select ttt from students3)
            ) end
        ) 
    or (EXISTS (
      select  
          subq_5.c0 as c0, 
          subq_5.c1 as c1
        from 
          (select  
                ref_29.ttt as c0, 
                subq_4.c1 as c1
              from 
                students3 as ref_29
              where (ref_29.ttt =
-- 1068812584
 ref_29.xxxxxxxx) 
                and (subq_4.c1 MOD
-- 1241691092
 ref_29.xxxxxxxx)) as subq_5
        where 37 ^
-- 882931519
 null))), 

jennifer_6 AS (select  
    ref_30.student_id2 as c0, 
    ref_30.student_id2 as c1, 
    nullif(ref_30.student_id3,
      subq_6.c0) as c2, 
    subq_6.c1 as c3, 
    subq_6.c0 as c4, 
    ref_30.student_id3 as c5
  from 
    students as ref_30
      inner join (select  
            ref_31.student_id3 as c0, 
            ref_31.student_id3 as c1, 
            ref_31.student_id2 as c2
          from 
            students as ref_31
          where (ref_31.student_id2 =
-- 870826427
 null) 
            or ((select student_id from students)
                 MOD
-- 1209328566
 ref_31.student_id3)) as subq_6
      on ((subq_6.c1 AND
-- 1493584485
 subq_6.c1) 
          and ((select xxxxxxxx from students3)
               =
-- 76645762
 (select ttt from students3)
              ))
  where (EXISTS (
      select  
          ref_34.student_id as c0, 
          ref_30.student_id2 as c1, 
          ref_34.student_id3 as c2, 
          subq_6.c2 as c3, 
          ref_33.ttt as c4, 
          subq_6.c1 as c5, 
          ref_32.student_id4 as c6, 
          ref_32.xxxxxxxx as c7, 
          ref_33.ttt as c8, 
          ref_32.student_id4 as c9, 
          subq_6.c1 as c10, 
          ref_32.ttt as c11, 
          subq_6.c1 as c12, 
          ref_30.student_id3 as c13, 
          ref_34.student_id3 as c14, 
          ref_32.xxxxxxxx as c15
        from 
          students3 as ref_32
            inner join students3 as ref_33
              inner join students as ref_34
              on ((ref_34.student_id is NULL) 
                  or ((ref_33.ttt is not NULL) 
                    and ((ref_33.ttt OR
-- 1368148863
 ref_33.xxxxxxxx) 
                      or ((ref_30.student_id |
-- 537430026
 ref_33.xxxxxxxx) 
                        and (ref_34.student_id2 |
-- 956188387
 10)))))
            on (ref_32.ttt = ref_33.ttt )
        where EXISTS (
          select  
              subq_6.c2 as c0, 
              ref_35.xxxxxxxx as c1, 
              ref_35.ttt as c2
            from 
              students3 as ref_35
            where ref_32.ttt OR
-- 1368148863
 ref_32.xxxxxxxx))) 
    or (ref_30.student_id2 *
-- 979977447
 (select xxxxxxxx from students3)
        )), 

jennifer_7 AS (select  
    sign
-- 1717658433
(
      subq_7.c2) as c0, 
    subq_7.c2 as c1, 
    case when EXISTS (
        select  
            ref_37.student_id3 as c0, 
            subq_7.c2 as c1, 
            ref_37.student_id3 as c2, 
            ref_37.student_id2 as c3, 
            ref_37.student_id3 as c4, 
            ref_37.student_id as c5, 
            79 as c6, 
            ref_37.student_id2 as c7, 
            subq_7.c2 as c8
          from 
            students as ref_37
          where ((1=1)) 
            and (null MOD
-- 157734505
 (select ttt from students3)
                )) then subq_7.c1 else subq_7.c1 end
       as c2
  from 
    (select  
          ref_36.student_id3 as c0, 
          ref_36.student_id3 as c1, 
          ref_36.student_id3 as c2
        from 
          students as ref_36
        where null !=
-- 1236945942
 52) as subq_7
  where case when (1<>1) then SPACE
-- 2106179553
(
        pow
-- 688612949
(
          null,
          subq_7.c2)) else SPACE
-- 2106179553
(
        pow
-- 688612949
(
          null,
          subq_7.c2)) end
       MOD
-- 713726734
 null), 

jennifer_8 AS (select  
    ref_38.student_id2 as c0, 
    ref_38.student_id as c1, 
    ref_38.student_id as c2, 
    ref_38.student_id2 as c3, 
    case when EXISTS (
        select  
            ref_39.student_id2 as c0, 
            ref_38.student_id as c1, 
            ref_39.student_id as c2, 
            ref_38.student_id3 as c3, 
            ref_39.student_id2 as c4, 
            ref_39.student_id3 as c5, 
            ref_39.student_id2 as c6, 
            ref_39.student_id as c7, 
            (select student_id3 from students)
               as c8, 
            ref_38.student_id3 as c9, 
            ref_39.student_id3 as c10, 
            ref_39.student_id2 as c11, 
            (select student_id4 from students3)
               as c12, 
            ref_39.student_id2 as c13, 
            ref_39.student_id3 as c14, 
            ref_38.student_id2 as c15
          from 
            students as ref_39
          where ref_39.student_id2 AND
-- 1493584485
 ref_39.student_id2) then ref_38.student_id3 else ref_38.student_id3 end
       as c4, 
    ref_38.student_id as c5, 
    ref_38.student_id as c6, 
    ref_38.student_id3 as c7, 
    ref_38.student_id as c8, 
    ref_38.student_id3 as c9, 
    ref_38.student_id as c10, 
    ref_38.student_id as c11, 
    ref_38.student_id as c12, 
    ref_38.student_id as c13, 
    (select student_id from students)
       as c14, 
    ref_38.student_id2 as c15, 
    ref_38.student_id2 as c16, 
    ref_38.student_id2 as c17, 
    ref_38.student_id3 as c18, 
    nullif(ref_38.student_id,
      ref_38.student_id3) as c19, 
    ref_38.student_id as c20
  from 
    students as ref_38
  where case when (1<>1) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       =
-- 76645762
 coalesce(null,
      null))
select  
    subq_8.c5 as c0, 
    subq_8.c3 as c1, 
    subq_8.c0 as c2
  from 
    (select  
          ref_43.c2 as c0, 
          ref_41.xxxxxxxx as c1, 
          ref_40.c1 as c2, 
          ref_41.xxxxxxxx as c3, 
          ref_41.student_id4 as c4, 
          ref_42.c0 as c5
        from 
          jennifer_7 as ref_40
              inner join students3 as ref_41
              on (ref_40.c1 is NULL)
            inner join jennifer_4 as ref_42
              left join jennifer_6 as ref_43
              on (ref_42.c13 is not NULL)
            on (((((1=1)) 
                    or (ref_41.xxxxxxxx >
-- 686215406
 ref_42.c17)) 
                  or (ref_41.xxxxxxxx >=
-- 1180287895
 ref_41.xxxxxxxx)) 
                or (ref_42.c4 /
-- 1607021784
 ref_42.c16))
        where (ref_41.xxxxxxxx &&
-- 1234451739
 ref_42.c0) 
          and (ref_42.c2 %
-- 1198766761
 ref_42.c15)) as subq_8
  where (nullif(null,
        VALUES
-- 246801839
(
          subq_8.c0)) /
-- 1413510974
 null) 
    or ((case when EXISTS (
            select distinct 
                ref_44.c2 as c0, 
                subq_8.c5 as c1, 
                ref_45.c0 as c2, 
                ref_45.c0 as c3, 
                ref_44.c2 as c4, 
                ref_44.c2 as c5, 
                ref_44.c1 as c6, 
                ref_44.c1 as c7, 
                ref_45.c1 as c8, 
                subq_8.c3 as c9
              from 
                jennifer_7 as ref_44
                  inner join jennifer_2 as ref_45
                  on (subq_8.c1 &&
-- 1234451739
 subq_8.c5)
              where (select ttt from students3)
                   AND
-- 602188113
 ref_45.c0) then null else null end
           !=
-- 272267
 POWER
-- 44654782
(
          (select student_id4 from students3)
            ,
          subq_8.c4)) 
      or (subq_8.c1 OR
-- 1434569908
 subq_8.c2))
