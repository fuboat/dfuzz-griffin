WITH 
jennifer_0 AS (select  
    (select student_id from students)
       as c0, 
    case when subq_0.c1 MOD
-- 410409117
 subq_0.c0 then ref_6.ttt else ref_6.ttt end
       as c1, 
    ref_9.xxxxxxxx as c2
  from 
    (select  
            ref_2.ttt as c0, 
            ref_1.xxxxxxxx as c1
          from 
            students as ref_0
              right join students3 as ref_1
                inner join students3 as ref_2
                on (ref_1.ttt = ref_2.ttt )
              on (ref_2.xxxxxxxx %
-- 511702305
 ref_0.student_id2)
          where ((1=1)) 
            and ((ref_1.ttt ||
-- 435889744
 ref_1.xxxxxxxx) 
              and (((1=1)) 
                or (EXISTS (
                  select  
                      ref_2.student_id4 as c0, 
                      ref_3.student_id as c1, 
                      ref_2.xxxxxxxx as c2, 
                      ref_3.student_id as c3, 
                      ref_1.xxxxxxxx as c4, 
                      ref_0.student_id3 as c5, 
                      ref_2.ttt as c6, 
                      32 as c7, 
                      ref_3.student_id as c8, 
                      ref_3.student_id3 as c9, 
                      ref_3.student_id as c10, 
                      ref_1.xxxxxxxx as c11, 
                      ref_2.xxxxxxxx as c12, 
                      ref_3.student_id as c13, 
                      ref_1.ttt as c14, 
                      ref_1.student_id4 as c15, 
                      ref_0.student_id2 as c16
                    from 
                      students as ref_3
                    where EXISTS (
                      select  
                          ref_1.xxxxxxxx as c0, 
                          ref_2.xxxxxxxx as c1
                        from 
                          students3 as ref_4
                        where ((ref_4.xxxxxxxx <>
-- 1069755936
 ref_0.student_id3) 
                            or (((1=1)) 
                              and (ref_1.ttt =
-- 1065103348
 ref_4.ttt))) 
                          or (ref_1.xxxxxxxx >
-- 1371499336
 ref_2.ttt))))))) as subq_0
      right join students as ref_5
        inner join students3 as ref_6
            inner join students as ref_7
              right join students as ref_8
                inner join students3 as ref_9
                on (ref_9.xxxxxxxx !=
-- 2145174067
 ref_8.student_id3)
              on (ref_7.student_id2 = ref_8.student_id )
            on (ref_6.xxxxxxxx |
-- 1605539862
 ref_9.xxxxxxxx)
          right join (select  
                ref_10.student_id3 as c0, 
                ref_10.student_id3 as c1
              from 
                students as ref_10
              where (1<>1)) as subq_1
          on (ref_6.student_id4 = subq_1.c0 )
        on (ref_6.xxxxxxxx ^
-- 1026413173
 88)
      on ((1<>1))
  where subq_0.c0 >=
-- 1520223205
 coalesce((select student_id4 from students3)
        ,
      ref_7.student_id2)), 

jennifer_1 AS (select  
    subq_2.c1 as c0, 
    subq_2.c1 as c1, 
    6 as c2, 
    subq_2.c0 as c3, 
    subq_2.c1 as c4, 
    subq_2.c1 as c5
  from 
    (select  
          ref_11.student_id2 as c0, 
          ref_11.student_id3 as c1, 
          ref_11.student_id3 as c2
        from 
          students as ref_11
        where (null <
-- 496987743
 (select xxxxxxxx from students3)
              ) 
          and (null |
-- 1605539862
 null)) as subq_2
  where atan2
-- 924774222
(
      case when ((subq_2.c2 &&
-- 402724286
 (select ttt from students3)
                ) 
            or ((select xxxxxxxx from students3)
                 MOD
-- 1989806367
 (select xxxxxxxx from students3)
                )) 
          or (subq_2.c1 is NULL) then SHA
-- 1140082830
(
          subq_2.c0) else SHA
-- 1140082830
(
          subq_2.c0) end
        ,
      subq_2.c0) ||
-- 1985433483
 subq_2.c1), 

jennifer_2 AS (select  
    ref_17.ttt as c0, 
    ref_13.student_id3 as c1, 
    (select student_id4 from students3)
       as c2, 
    ref_16.student_id4 as c3, 
    subq_4.c6 as c4, 
    (select student_id4 from students3)
       as c5, 
    ref_17.student_id4 as c6, 
    subq_4.c7 as c7
  from 
    (select  
            ref_12.student_id2 as c0, 
            ref_12.student_id2 as c1, 
            ref_12.student_id2 as c2, 
            ref_12.student_id2 as c3
          from 
            students as ref_12
          where (ref_12.student_id2 &
-- 1918502651
 null) 
            or ((select xxxxxxxx from students3)
                 <>
-- 638422090
 (select ttt from students3)
                )) as subq_3
      left join students as ref_13
          inner join (select  
                ref_14.student_id as c0, 
                ref_14.student_id as c1, 
                ref_14.student_id3 as c2, 
                ref_14.student_id3 as c3, 
                ref_14.student_id2 as c4, 
                ref_14.student_id2 as c5, 
                ref_14.student_id as c6, 
                ref_14.student_id3 as c7, 
                ref_14.student_id as c8, 
                ref_14.student_id2 as c9, 
                ref_14.student_id3 as c10
              from 
                students as ref_14
              where (select xxxxxxxx from students3)
                   AND
-- 677870460
 null) as subq_4
          on (subq_4.c4 =
-- 1950955939
 null)
        inner join students as ref_15
            inner join students3 as ref_16
              inner join students3 as ref_17
              on (ref_16.xxxxxxxx = ref_17.xxxxxxxx )
            on (ref_15.student_id2 = ref_16.student_id4 )
          inner join students3 as ref_18
            right join students3 as ref_19
            on (ref_18.student_id4 = ref_19.student_id4 )
          on (ref_17.ttt = ref_19.ttt )
        on (ref_18.xxxxxxxx <>
-- 1069755936
 subq_4.c10)
      on ((((1<>1)) 
            and (subq_4.c10 is not NULL)) 
          or (ref_17.ttt <
-- 496987743
 ref_19.xxxxxxxx))
  where EXISTS (
    select  
        ref_17.ttt as c0, 
        ref_13.student_id2 as c1, 
        ref_19.student_id4 as c2, 
        ref_18.student_id4 as c3, 
        ref_21.student_id4 as c4, 
        ref_13.student_id as c5, 
        ref_13.student_id3 as c6, 
        case when EXISTS (
            select  
                ref_13.student_id2 as c0, 
                ref_18.student_id4 as c1, 
                ref_18.ttt as c2, 
                ref_22.xxxxxxxx as c3, 
                subq_4.c4 as c4, 
                subq_3.c0 as c5, 
                ref_13.student_id as c6, 
                (select student_id3 from students)
                   as c7, 
                ref_13.student_id as c8
              from 
                students3 as ref_22
              where ref_16.xxxxxxxx *
-- 1911165193
 ref_22.student_id4) then ref_13.student_id else ref_13.student_id end
           as c7
      from 
        (select  
                93 as c0, 
                ref_16.ttt as c1, 
                ref_17.student_id4 as c2, 
                ref_20.student_id3 as c3, 
                subq_4.c3 as c4, 
                ref_18.ttt as c5, 
                ref_16.xxxxxxxx as c6, 
                ref_19.ttt as c7
              from 
                students as ref_20
              where (1<>1)) as subq_5
          inner join students3 as ref_21
          on (ref_16.xxxxxxxx >=
-- 1129033333
 ref_18.xxxxxxxx)
      where (ref_16.ttt is NULL) 
        or ((ref_18.ttt XOR
-- 104152274
 subq_4.c9) 
          or (ref_17.ttt &&
-- 927612902
 ref_13.student_id3)))), 

jennifer_3 AS (select  
    ref_23.student_id2 as c0, 
    ref_23.student_id3 as c1, 
    ref_23.student_id as c2, 
    ref_23.student_id3 as c3, 
    ref_23.student_id3 as c4
  from 
    students as ref_23
  where (select ttt from students3)
       >
-- 1414647625
 (select xxxxxxxx from students3)
      ), 

jennifer_4 AS (select  
    subq_7.c2 as c0, 
    subq_7.c1 as c1, 
    subq_7.c2 as c2, 
    case when (subq_7.c1 is not NULL) 
        and (subq_7.c1 >=
-- 1129033333
 subq_7.c2) then subq_7.c3 else subq_7.c3 end
       as c3, 
    case when EXISTS (
        select  
            subq_7.c2 as c0, 
            ref_27.student_id4 as c1, 
            ref_27.student_id4 as c2
          from 
            students as ref_25
                inner join students3 as ref_26
                on (subq_7.c3 <>
-- 1856669179
 ref_26.xxxxxxxx)
              inner join students3 as ref_27
              on (ref_25.student_id3 = ref_27.student_id4 )
          where (ref_26.ttt <
-- 165344818
 subq_7.c0) 
            and (ref_25.student_id2 !=
-- 35005211
 ref_27.xxxxxxxx)) then subq_7.c1 else subq_7.c1 end
       as c4
  from 
    (select  
          (select ttt from students3)
             as c0, 
          subq_6.c0 as c1, 
          subq_6.c0 as c2, 
          subq_6.c0 as c3
        from 
          (select  
                ref_24.xxxxxxxx as c0
              from 
                students3 as ref_24
              where ((ref_24.ttt <=
-- 1529195746
 ref_24.ttt) 
                  and ((1<>1))) 
                and (ref_24.xxxxxxxx is not NULL)) as subq_6
        where subq_6.c0 &
-- 1956297539
 subq_6.c0) as subq_7
  where (92 is NULL) 
    or ((subq_7.c1 ||
-- 524133589
 (select student_id4 from students3)
          ) 
      and (69 /
-- 1139901474
 null))), 

jennifer_5 AS (select  
    MD5
-- 1132205946
(
      concat_ws
-- 1663925721
(
        (select xxxxxxxx from students3)
          ,
        subq_8.c17)) as c0, 
    subq_8.c3 as c1, 
    UUID_TO_BIN
-- 2135962564
(
      subq_8.c21,
      subq_8.c21) as c2
  from 
    (select  
          (select student_id3 from students)
             as c0, 
          ref_28.student_id3 as c1, 
          ref_29.student_id2 as c2, 
          ref_29.student_id2 as c3, 
          ref_28.student_id2 as c4, 
          (select student_id4 from students3)
             as c5, 
          ref_29.student_id3 as c6, 
          ref_29.student_id3 as c7, 
          ref_28.student_id as c8, 
          ref_29.student_id as c9, 
          ref_28.student_id2 as c10, 
          ref_29.student_id as c11, 
          ref_29.student_id2 as c12, 
          ref_28.student_id3 as c13, 
          ref_28.student_id2 as c14, 
          ref_28.student_id2 as c15, 
          ref_28.student_id2 as c16, 
          ref_28.student_id as c17, 
          ref_29.student_id3 as c18, 
          ref_28.student_id as c19, 
          ref_28.student_id as c20, 
          (select ttt from students3)
             as c21
        from 
          students as ref_28
            inner join students as ref_29
            on ((select xxxxxxxx from students3)
                   ||
-- 524133589
 ref_29.student_id3)
        where null XOR
-- 1106059479
 floor
-- 957333399
(
            ref_29.student_id2)) as subq_8
  where subq_8.c17 ||
-- 272020127
 subq_8.c21), 

jennifer_6 AS (select  
    ref_30.ttt as c0
  from 
    students3 as ref_30
  where coalesce(ref_30.xxxxxxxx,
      ref_30.xxxxxxxx) OR
-- 1386418627
 ref_30.student_id4), 

jennifer_7 AS (select  
    ref_31.student_id4 as c0, 
    ref_31.xxxxxxxx as c1, 
    ref_31.ttt as c2, 
    ref_31.ttt as c3, 
    ref_31.student_id4 as c4, 
    nullif(ref_31.xxxxxxxx,
      (select xxxxxxxx from students3)
        ) as c5
  from 
    students3 as ref_31
  where EXISTS (
    select  
        BIT_LENGTH
-- 1968922326
(
          57) as c0, 
        case when ref_32.ttt *
-- 112805732
 ref_32.student_id4 then (select ttt from students3)
             else (select ttt from students3)
             end
           as c1, 
        ref_32.ttt as c2, 
        (select student_id3 from students)
           as c3, 
        ref_32.ttt as c4, 
        ref_32.xxxxxxxx as c5, 
        ref_31.xxxxxxxx as c6, 
        ref_32.ttt as c7, 
        ref_32.student_id4 as c8, 
        28 as c9, 
        ref_32.ttt as c10, 
        ref_31.student_id4 as c11, 
        ref_31.ttt as c12, 
        ref_31.ttt as c13, 
        ref_31.xxxxxxxx as c14, 
        ref_32.xxxxxxxx as c15, 
        ref_32.xxxxxxxx as c16, 
        ref_31.xxxxxxxx as c17
      from 
        students3 as ref_32
      where (select student_id from students)
           ^
-- 2069110699
 null)), 

jennifer_8 AS (select  
    ref_33.student_id2 as c0, 
    ref_33.student_id3 as c1, 
    (select ttt from students3)
       as c2, 
    ref_33.student_id3 as c3, 
    ref_33.student_id2 as c4, 
    ref_33.student_id as c5, 
    99 as c6
  from 
    students as ref_33
  where case when null *
-- 111537764
 null then case when case when (1=1) then ref_33.student_id else ref_33.student_id end
             MOD
-- 1433102829
 case when (ref_33.student_id ^
-- 2077211388
 (select ttt from students3)
                  ) 
              and (null MOD
-- 12260289
 ref_33.student_id2) then (select ttt from students3)
               else (select ttt from students3)
               end
             then null else null end
         else case when case when (1=1) then ref_33.student_id else ref_33.student_id end
             MOD
-- 1433102829
 case when (ref_33.student_id ^
-- 2077211388
 (select ttt from students3)
                  ) 
              and (null MOD
-- 12260289
 ref_33.student_id2) then (select ttt from students3)
               else (select ttt from students3)
               end
             then null else null end
         end
       <
-- 492067917
 ref_33.student_id), 

jennifer_9 AS (select  
    subq_10.c0 as c0, 
    case when ((select xxxxxxxx from students3)
             >=
-- 1908518808
 subq_10.c0) 
        and ((1<>1)) then subq_10.c0 else subq_10.c0 end
       as c1, 
    MAKEDATE
-- 1122249809
(
      nullif((select xxxxxxxx from students3)
          ,
        (select xxxxxxxx from students3)
          ),
      subq_10.c0) as c2, 
    subq_10.c0 as c3, 
    96 as c4, 
    subq_10.c0 as c5, 
    subq_10.c0 as c6, 
    COALESCE
-- 649785905
(
      null,
      null) as c7, 
    (select xxxxxxxx from students3)
       as c8, 
    subq_10.c0 as c9, 
    32 as c10, 
    subq_10.c0 as c11
  from 
    (select  
          subq_9.c1 as c0
        from 
          (select  
                ref_34.student_id3 as c0, 
                52 as c1, 
                ref_34.student_id as c2, 
                ref_34.student_id3 as c3, 
                (select student_id3 from students)
                   as c4, 
                ref_35.student_id2 as c5, 
                ref_35.student_id3 as c6, 
                ref_35.student_id3 as c7
              from 
                students as ref_34
                  inner join students as ref_35
                  on (ref_34.student_id3 = ref_35.student_id )
              where (ref_35.student_id2 is NULL) 
                or (ref_34.student_id2 <>
-- 437116466
 null)) as subq_9
        where subq_9.c7 ||
-- 345367818
 subq_9.c5) as subq_10
  where PERIOD_ADD
-- 1246447757
(
      case when (select xxxxxxxx from students3)
             OR
-- 70788355
 (select xxxxxxxx from students3)
             then case when (select ttt from students3)
               *
-- 1713258270
 null then null else null end
           else case when (select ttt from students3)
               *
-- 1713258270
 null then null else null end
           end
        ,
      case when (subq_10.c0 &
-- 1889947178
 subq_10.c0) 
          and ((select ttt from students3)
               &&
-- 660260756
 (select xxxxxxxx from students3)
              ) then null else null end
        ) >=
-- 1548348142
 null), 

jennifer_10 AS (select  
    ref_36.xxxxxxxx as c0, 
    subq_11.c1 as c1
  from 
    students3 as ref_36
      inner join (select  
            ref_37.student_id as c0, 
            (select xxxxxxxx from students3)
               as c1, 
            ref_37.student_id3 as c2
          from 
            students as ref_37
          where ref_37.student_id /
-- 1239036029
 ref_37.student_id3) as subq_11
      on ((ref_36.xxxxxxxx XOR
-- 159473059
 ref_36.ttt) 
          or (((1<>1)) 
            and ((subq_11.c1 is not NULL) 
              or ((22 is not NULL) 
                or (ref_36.xxxxxxxx |
-- 628974580
 ref_36.student_id4)))))
  where subq_11.c0 LIKE
-- 1473144500
 ref_36.ttt), 

jennifer_11 AS (select  
    ref_38.ttt as c0, 
    ref_38.ttt as c1
  from 
    students3 as ref_38
  where LTRIM
-- 1101457716
(
      ref_38.ttt) &&
-- 927612902
 ref_38.student_id4), 

jennifer_12 AS (select  
    subq_12.c3 as c0, 
    subq_12.c4 as c1, 
    37 as c2, 
    coalesce(subq_12.c1,
      subq_12.c0) as c3, 
    subq_12.c3 as c4, 
    subq_12.c1 as c5, 
    case when (subq_12.c0 <=
-- 1346811305
 subq_12.c4) 
        and (null &&
-- 327254586
 null) then subq_12.c0 else subq_12.c0 end
       as c6, 
    subq_12.c1 as c7, 
    subq_12.c0 as c8
  from 
    (select  
          58 as c0, 
          ref_39.student_id4 as c1, 
          SUBDATE
-- 1211608254
(
            ref_39.student_id4,
            ref_39.student_id4) as c2, 
          ref_39.student_id4 as c3, 
          ref_39.ttt as c4
        from 
          students3 as ref_39
        where null XOR
-- 1369356620
 ref_39.xxxxxxxx) as subq_12
  where null LIKE
-- 1113502215
 subq_12.c4), 

jennifer_13 AS (select  
    subq_13.c4 as c0, 
    ref_41.student_id2 as c1, 
    subq_13.c11 as c2, 
    ref_42.student_id4 as c3, 
    ref_44.student_id3 as c4, 
    subq_13.c11 as c5, 
    case when subq_13.c2 LIKE
-- 1144278050
 ref_40.ttt then ref_41.student_id3 else ref_41.student_id3 end
       as c6
  from 
    students3 as ref_40
        right join students as ref_41
          inner join students3 as ref_42
              inner join students as ref_43
              on ((ref_42.xxxxxxxx |
-- 1605539862
 ref_42.xxxxxxxx) 
                  and (ref_43.student_id3 is not NULL))
            inner join students as ref_44
            on (ref_43.student_id2 = ref_44.student_id )
          on (ref_41.student_id <
-- 1172755590
 ref_41.student_id3)
        on ((ref_40.xxxxxxxx /
-- 1875335928
 ref_42.ttt) 
            or ((1=1)))
      right join (select  
            30 as c0, 
            ref_45.student_id4 as c1, 
            (select ttt from students3)
               as c2, 
            ref_45.xxxxxxxx as c3, 
            55 as c4, 
            ref_45.xxxxxxxx as c5, 
            ref_45.xxxxxxxx as c6, 
            ref_45.student_id4 as c7, 
            ref_45.student_id4 as c8, 
            ref_45.ttt as c9, 
            ref_45.ttt as c10, 
            ref_45.xxxxxxxx as c11, 
            ref_45.student_id4 as c12, 
            73 as c13
          from 
            students3 as ref_45
          where (ref_45.student_id4 /
-- 1139901474
 ref_45.ttt) 
            and ((1<>1))) as subq_13
      on (ref_42.ttt >
-- 2006811972
 ref_43.student_id3)
  where VALUES
-- 1736034190
(
      ref_44.student_id) ||
-- 524133589
 ref_43.student_id)
select  
    ref_46.student_id as c0
  from 
    students as ref_46
      inner join jennifer_1 as ref_47
              inner join jennifer_5 as ref_48
              on (ref_47.c4 = ref_48.c1 )
            left join jennifer_13 as ref_49
              inner join jennifer_7 as ref_50
              on (ref_49.c0 = ref_50.c0 )
            on (ref_50.c2 %
-- 1656478042
 ref_49.c6)
          inner join jennifer_4 as ref_51
          on ((select student_id from students)
                 LIKE
-- 1812282134
 ref_51.c4)
        right join jennifer_1 as ref_52
        on (ref_51.c4 /
-- 352118606
 ref_51.c3)
      on (ref_47.c0 is not NULL)
  where (case when (1<>1) then ref_48.c1 else ref_48.c1 end
         =
-- 296864819
 ref_50.c0) 
    or ((1=1))
