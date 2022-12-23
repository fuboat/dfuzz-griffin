WITH 
jennifer_0 AS (select  
    (select student_id from students)
       as c0, 
    ref_2.xxxxxxxx as c1, 
    60 as c2, 
    subq_0.c10 as c3, 
    (select student_id from students)
       as c4, 
    ref_2.ttt as c5
  from 
    (select  
            (select student_id2 from students)
               as c0, 
            ref_0.ttt as c1, 
            ref_0.xxxxxxxx as c2, 
            ref_0.xxxxxxxx as c3, 
            ref_0.xxxxxxxx as c4, 
            ref_0.xxxxxxxx as c5, 
            ref_0.ttt as c6, 
            ref_0.ttt as c7, 
            ref_0.ttt as c8, 
            ref_0.student_id4 as c9, 
            ref_0.xxxxxxxx as c10, 
            ref_0.xxxxxxxx as c11, 
            ref_0.student_id4 as c12, 
            ref_0.student_id4 as c13, 
            ref_0.student_id4 as c14
          from 
            students3 as ref_0
          where (ref_0.student_id4 ^
-- 235745791
 ref_0.ttt) 
            and ((ref_0.xxxxxxxx MOD
-- 1707056552
 ref_0.xxxxxxxx) 
              or ((1<>1)))) as subq_0
      left join students3 as ref_1
        inner join students3 as ref_2
        on ((select xxxxxxxx from students3)
               <>
-- 1065103348
 ref_2.student_id4)
      on ((select student_id from students)
             AND
-- 496060028
 ref_2.xxxxxxxx)
  where ref_1.student_id4 !=
-- 783368690
 case when (ref_1.ttt ||
-- 1215828993
 subq_0.c14) 
        and (ref_1.student_id4 OR
-- 104152274
 (select xxxxxxxx from students3)
            ) then VALUES
-- 893920964
(
        subq_0.c1) else VALUES
-- 893920964
(
        subq_0.c1) end
      ), 

jennifer_1 AS (select distinct 
    subq_1.c1 as c0, 
    subq_1.c2 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3
  from 
    (select  
          ref_3.xxxxxxxx as c0, 
          ref_3.ttt as c1, 
          ref_3.student_id4 as c2
        from 
          students3 as ref_3
        where ref_3.student_id4 ^
-- 1204462951
 ref_3.xxxxxxxx) as subq_1
  where (select xxxxxxxx from students3)
       &&
-- 631704567
 case when subq_1.c2 >
-- 882160379
 subq_1.c2 then subq_1.c1 else subq_1.c1 end
      ), 

jennifer_2 AS (select  
    subq_2.c1 as c0, 
    subq_2.c1 as c1
  from 
    (select  
          ref_4.xxxxxxxx as c0, 
          ref_4.ttt as c1
        from 
          students3 as ref_4
        where ref_4.student_id4 OR
-- 104152274
 ref_4.xxxxxxxx) as subq_2
  where subq_2.c0 *
-- 1275373743
 subq_2.c0), 

jennifer_3 AS (select  
    subq_4.c5 as c0
  from 
    (select  
          subq_3.c17 as c0, 
          subq_3.c18 as c1, 
          subq_3.c4 as c2, 
          subq_3.c7 as c3, 
          subq_3.c5 as c4, 
          subq_3.c8 as c5, 
          case when subq_3.c20 AND
-- 1192707556
 (select ttt from students3)
                 then subq_3.c11 else subq_3.c11 end
             as c6, 
          subq_3.c15 as c7, 
          subq_3.c11 as c8, 
          subq_3.c20 as c9, 
          subq_3.c9 as c10, 
          subq_3.c4 as c11, 
          subq_3.c8 as c12, 
          subq_3.c4 as c13, 
          subq_3.c11 as c14, 
          asin
-- 825060319
(
            (select ttt from students3)
              ) as c15, 
          subq_3.c22 as c16, 
          subq_3.c5 as c17
        from 
          (select  
                ref_5.student_id2 as c0, 
                ref_5.student_id3 as c1, 
                ref_5.student_id as c2, 
                ref_5.student_id3 as c3, 
                ref_5.student_id as c4, 
                ref_5.student_id3 as c5, 
                ref_5.student_id2 as c6, 
                ref_5.student_id2 as c7, 
                ref_5.student_id3 as c8, 
                ref_5.student_id3 as c9, 
                (select student_id2 from students)
                   as c10, 
                ref_5.student_id3 as c11, 
                ref_5.student_id2 as c12, 
                ref_5.student_id3 as c13, 
                ref_5.student_id as c14, 
                ref_5.student_id as c15, 
                ref_5.student_id2 as c16, 
                ref_5.student_id2 as c17, 
                ref_5.student_id3 as c18, 
                ref_5.student_id as c19, 
                (select xxxxxxxx from students3)
                   as c20, 
                30 as c21, 
                ref_5.student_id3 as c22
              from 
                students as ref_5
              where (null <=
-- 1665947468
 ref_5.student_id3) 
                and (ref_5.student_id2 is NULL)) as subq_3
        where subq_3.c20 <
-- 1529195746
 subq_3.c20) as subq_4
  where subq_4.c9 MOD
-- 1265204346
 subq_4.c4), 

jennifer_4 AS (select  
    ref_7.ttt as c0, 
    ref_7.xxxxxxxx as c1, 
    (select ttt from students3)
       as c2, 
    subq_5.c5 as c3, 
    ref_7.student_id4 as c4, 
    (select student_id3 from students)
       as c5, 
    ref_8.student_id as c6, 
    ref_6.ttt as c7, 
    ref_10.xxxxxxxx as c8, 
    subq_5.c7 as c9, 
    60 as c10, 
    ref_7.ttt as c11, 
    ref_9.xxxxxxxx as c12, 
    (select ttt from students3)
       as c13, 
    ref_10.xxxxxxxx as c14, 
    coalesce(ref_6.xxxxxxxx,
      subq_5.c9) as c15, 
    subq_5.c8 as c16, 
    ref_6.student_id4 as c17
  from 
    students3 as ref_6
      inner join students3 as ref_7
            inner join students as ref_8
              inner join students3 as ref_9
              on (ref_9.student_id4 LIKE
-- 1722060049
 ref_9.ttt)
            on (ref_9.ttt <=
-- 745425661
 ref_9.student_id4)
          inner join students3 as ref_10
          on ((1=1))
        right join (select  
              ref_11.xxxxxxxx as c0, 
              ref_11.student_id4 as c1, 
              ref_11.student_id4 as c2, 
              ref_11.student_id4 as c3, 
              ref_11.student_id4 as c4, 
              ref_11.ttt as c5, 
              ref_11.ttt as c6, 
              ref_11.student_id4 as c7, 
              ref_11.student_id4 as c8, 
              ref_11.xxxxxxxx as c9, 
              ref_11.ttt as c10, 
              ref_11.ttt as c11, 
              ref_11.xxxxxxxx as c12
            from 
              students3 as ref_11
            where ref_11.student_id4 !=
-- 1365180540
 ref_11.student_id4) as subq_5
        on ((subq_5.c2 ^
-- 235745791
 ref_7.ttt) 
            and (((1=1)) 
              or ((select xxxxxxxx from students3)
                   is NULL)))
      on (subq_5.c10 AND
-- 1750003033
 ref_7.ttt)
  where ref_9.student_id4 MOD
-- 2004504234
 ref_10.student_id4), 

jennifer_5 AS (select  
    ref_12.student_id3 as c0
  from 
    students as ref_12
  where ref_12.student_id2 is not NULL), 

jennifer_6 AS (select  
    subq_6.c2 as c0, 
    coalesce(subq_6.c2,
      subq_6.c4) as c1, 
    subq_6.c0 as c2, 
    subq_6.c2 as c3, 
    ref_13.ttt as c4, 
    ref_13.student_id4 as c5, 
    ref_13.student_id4 as c6, 
    (select student_id2 from students)
       as c7
  from 
    students3 as ref_13
      inner join (select  
            ref_14.ttt as c0, 
            ref_14.ttt as c1, 
            ref_14.xxxxxxxx as c2, 
            ref_14.ttt as c3, 
            ref_14.xxxxxxxx as c4, 
            (select student_id3 from students)
               as c5
          from 
            students3 as ref_14
          where ref_14.ttt &
-- 939819582
 ref_14.ttt) as subq_6
      on (subq_6.c5 >=
-- 1023457753
 ref_13.student_id4)
  where ((EXISTS (
        select  
            ref_13.ttt as c0
          from 
            students3 as ref_15
          where (1=1))) 
      or (ref_13.xxxxxxxx |
-- 991810563
 ref_13.student_id4)) 
    or (subq_6.c0 <=
-- 1569229320
 subq_6.c2)), 

jennifer_7 AS (select  
    nullif(ref_16.student_id4,
      ref_16.student_id4) as c0, 
    ref_16.xxxxxxxx as c1, 
    ref_16.student_id4 as c2, 
    13 as c3, 
    case when (ref_16.student_id4 is NULL) 
        or ((ref_16.xxxxxxxx is not NULL) 
          and (ref_16.xxxxxxxx &
-- 1984210012
 ref_16.ttt)) then ref_16.xxxxxxxx else ref_16.xxxxxxxx end
       as c4, 
    ref_16.ttt as c5, 
    ref_16.xxxxxxxx as c6, 
    ref_16.ttt as c7, 
    ref_16.ttt as c8, 
    ref_16.ttt as c9, 
    ref_16.xxxxxxxx as c10, 
    ref_16.xxxxxxxx as c11, 
    ref_16.xxxxxxxx as c12, 
    ref_16.xxxxxxxx as c13, 
    ref_16.student_id4 as c14, 
    ref_16.xxxxxxxx as c15, 
    ref_16.student_id4 as c16, 
    ref_16.xxxxxxxx as c17, 
    ref_16.student_id4 as c18, 
    ref_16.ttt as c19, 
    coalesce(ref_16.ttt,
      nullif(ref_16.ttt,
        nullif(ref_16.ttt,
          ref_16.ttt))) as c20, 
    ref_16.ttt as c21, 
    case when ref_16.student_id4 is not NULL then pow
-- 583988229
(
        ref_16.student_id4,
        null) else pow
-- 583988229
(
        ref_16.student_id4,
        null) end
       as c22
  from 
    students3 as ref_16
  where (ref_16.ttt is not NULL) 
    or ((1=1))), 

jennifer_8 AS (select  
    ref_17.ttt as c0, 
    ref_17.ttt as c1, 
    ref_17.xxxxxxxx as c2, 
    ref_17.student_id4 as c3, 
    61 as c4, 
    case when (ref_17.student_id4 <=
-- 1977648522
 ref_17.ttt) 
        or (null &
-- 1469348094
 ref_17.student_id4) then ref_17.xxxxxxxx else ref_17.xxxxxxxx end
       as c5, 
    ref_17.ttt as c6, 
    nullif(ref_17.student_id4,
      ref_17.student_id4) as c7
  from 
    students3 as ref_17
  where (ref_17.ttt LIKE
-- 1144522535
 ref_17.student_id4) 
    and (ref_17.student_id4 LIKE
-- 1722060049
 ref_17.ttt)), 

jennifer_9 AS (select distinct 
    (select student_id4 from students3)
       as c0, 
    ref_24.student_id3 as c1
  from 
    (select  
            ref_18.student_id3 as c0
          from 
            students as ref_18
              inner join students3 as ref_19
              on (ref_19.ttt *
-- 1713258270
 ref_18.student_id2)
          where ref_18.student_id >
-- 630668850
 ref_19.xxxxxxxx) as subq_7
      inner join (select  
              ref_21.student_id3 as c0
            from 
              students3 as ref_20
                inner join students as ref_21
                on (((select ttt from students3)
                         ^
-- 1968217462
 ref_20.xxxxxxxx) 
                    or ((1<>1)))
            where ((ref_20.ttt MOD
-- 1450956042
 ref_21.student_id2) 
                and (((ref_20.xxxxxxxx *
-- 1869470124
 ref_21.student_id2) 
                    and (ref_20.student_id4 <
-- 1820388464
 ref_20.xxxxxxxx)) 
                  or ((1<>1)))) 
              and (ref_20.xxxxxxxx >
-- 452867621
 ref_20.student_id4)) as subq_8
        left join students3 as ref_22
          inner join students3 as ref_23
            left join students as ref_24
            on (ref_23.xxxxxxxx /
-- 165344818
 ref_23.xxxxxxxx)
          on ((ref_23.student_id4 OR
-- 1106059479
 ref_23.student_id4) 
              or ((ref_22.ttt *
-- 1713258270
 ref_23.student_id4) 
                or (ref_22.ttt !=
-- 1957747793
 ref_22.student_id4)))
        on ((ref_24.student_id3 MOD
-- 2004504234
 (select student_id from students)
                ) 
            or (((select xxxxxxxx from students3)
                   <=
-- 2113903881
 ref_22.xxxxxxxx) 
              or ((subq_8.c0 AND
-- 430253414
 ref_24.student_id2) 
                or ((select xxxxxxxx from students3)
                     *
-- 1869470124
 ref_22.student_id4))))
      on (ref_24.student_id3 *
-- 1117142618
 ref_22.ttt)
  where (ref_22.student_id4 &
-- 1918502651
 ref_24.student_id3) 
    or (ref_23.ttt =
-- 1070575321
 subq_8.c0)), 

jennifer_10 AS (select  
    ref_29.student_id as c0, 
    45 as c1, 
    28 as c2, 
    ref_28.student_id2 as c3
  from 
    students3 as ref_25
        left join (select  
                70 as c0, 
                ref_26.student_id2 as c1
              from 
                students as ref_26
              where (select xxxxxxxx from students3)
                   MOD
-- 1707056552
 null) as subq_9
          inner join students as ref_27
              inner join students as ref_28
              on ((select ttt from students3)
                     LIKE
-- 1144522535
 ref_28.student_id3)
            inner join students as ref_29
            on (ref_28.student_id3 = ref_29.student_id )
          on (ref_29.student_id3 is not NULL)
        on (ref_25.xxxxxxxx >=
-- 150517567
 ref_25.ttt)
      right join (select  
            ref_31.xxxxxxxx as c0, 
            (select ttt from students3)
               as c1, 
            ref_30.student_id4 as c2, 
            ref_31.xxxxxxxx as c3, 
            ref_31.ttt as c4
          from 
            students3 as ref_30
              inner join students3 as ref_31
              on (ref_30.xxxxxxxx = ref_31.xxxxxxxx )
          where ref_30.xxxxxxxx OR
-- 873524566
 ref_31.student_id4) as subq_10
      on ((select student_id from students)
             is not NULL)
  where EXISTS (
    select  
        ref_25.ttt as c0, 
        ref_25.student_id4 as c1, 
        ref_33.ttt as c2
      from 
        students as ref_32
          left join students3 as ref_33
          on (ref_28.student_id is NULL)
      where (ref_25.xxxxxxxx OR
-- 1745790417
 subq_10.c3) 
        and (subq_10.c3 XOR
-- 1675518157
 ref_29.student_id2))), 

jennifer_11 AS (select  
    case when subq_11.c8 AND
-- 1750003033
 (select ttt from students3)
           then 58 else 58 end
       as c0, 
    LTRIM
-- 2026366796
(
      subq_11.c7) as c1, 
    subq_11.c5 as c2, 
    subq_11.c5 as c3
  from 
    (select  
          38 as c0, 
          ref_34.ttt as c1, 
          ref_34.xxxxxxxx as c2, 
          ref_34.student_id4 as c3, 
          48 as c4, 
          ref_34.student_id4 as c5, 
          ref_34.ttt as c6, 
          ref_34.student_id4 as c7, 
          ref_34.ttt as c8, 
          ref_34.ttt as c9, 
          ref_34.xxxxxxxx as c10
        from 
          students3 as ref_34
        where ref_34.ttt &
-- 1477171087
 ref_34.xxxxxxxx) as subq_11
  where subq_11.c1 /
-- 1244316437
 subq_11.c3), 

jennifer_12 AS (select  
    ref_38.student_id4 as c0, 
    ref_38.ttt as c1, 
    subq_12.c0 as c2, 
    subq_12.c0 as c3, 
    subq_12.c0 as c4, 
    ref_38.student_id4 as c5, 
    subq_12.c0 as c6, 
    case when ref_38.xxxxxxxx is NULL then subq_12.c0 else subq_12.c0 end
       as c7, 
    subq_12.c0 as c8, 
    subq_12.c0 as c9, 
    ref_38.student_id4 as c10, 
    subq_12.c0 as c11
  from 
    (select  
            ref_36.xxxxxxxx as c0
          from 
            students3 as ref_35
                inner join students3 as ref_36
                on (ref_35.xxxxxxxx LIKE
-- 655495367
 ref_36.ttt)
              inner join students as ref_37
              on (ref_36.student_id4 <
-- 1272469786
 (select student_id from students)
                    )
          where ref_35.student_id4 &
-- 1889947178
 ref_35.ttt) as subq_12
      inner join students3 as ref_38
      on ((select ttt from students3)
             %
-- 608413784
 ref_38.xxxxxxxx)
  where subq_12.c0 is NULL), 

jennifer_13 AS (select  
    ref_39.student_id as c0, 
    ref_39.student_id as c1, 
    ref_39.student_id3 as c2, 
    case when (EXISTS (
          select  
              ref_40.student_id2 as c0
            from 
              students as ref_40
            where ref_39.student_id is NULL)) 
        and (((((select xxxxxxxx from students3)
                   =
-- 917679292
 (select student_id from students)
                  ) 
              or (((select ttt from students3)
                     /
-- 1960709859
 null) 
                or ((select ttt from students3)
                     &&
-- 402724286
 (select xxxxxxxx from students3)
                    ))) 
            or (null ^
-- 962033002
 null)) 
          or (ref_39.student_id2 AND
-- 430253414
 ref_39.student_id3)) then coalesce(ref_39.student_id,
        log
-- 536359574
(
          ref_39.student_id3,
          ref_39.student_id3)) else coalesce(ref_39.student_id,
        log
-- 536359574
(
          ref_39.student_id3,
          ref_39.student_id3)) end
       as c3, 
    ref_39.student_id2 as c4, 
    ref_39.student_id2 as c5
  from 
    students as ref_39
  where ref_39.student_id3 =
-- 846811127
 ref_39.student_id3)
select  
    ref_51.c15 as c0, 
    ref_41.c5 as c1, 
    (select xxxxxxxx from students3)
       as c2, 
    ref_47.c2 as c3, 
    ref_53.c5 as c4, 
    case when ref_49.c1 is not NULL then ref_52.c1 else ref_52.c1 end
       as c5, 
    ref_49.c1 as c6, 
    ref_48.c2 as c7, 
    ref_52.c2 as c8, 
    ref_52.c1 as c9
  from 
    jennifer_6 as ref_41
        inner join jennifer_3 as ref_42
        on ((ref_42.c0 is not NULL) 
            and (ref_41.c4 %
-- 1059961393
 ref_41.c4))
      left join students as ref_43
              inner join jennifer_0 as ref_44
                inner join students3 as ref_45
                on (ref_44.c2 = ref_45.student_id4 )
              on ((1<>1))
            left join jennifer_10 as ref_46
                left join jennifer_11 as ref_47
                on (ref_46.c0 = ref_47.c0 )
              right join jennifer_7 as ref_48
              on (null ^
-- 1204275569
 ref_48.c19)
            on (ref_44.c2 = ref_46.c0 )
          inner join jennifer_13 as ref_49
              left join jennifer_13 as ref_50
              on (null >
-- 524688209
 (select xxxxxxxx from students3)
                    )
            right join jennifer_4 as ref_51
            on (((1<>1)) 
                and ((ref_51.c1 /
-- 352118606
 ref_49.c2) 
                  or ((ref_51.c14 |
-- 2033505236
 null) 
                    and (((1=1)) 
                      and (ref_51.c12 ^
-- 1655035325
 ref_51.c9)))))
          on (ref_47.c2 AND
-- 496060028
 ref_48.c4)
        right join jennifer_11 as ref_52
          right join jennifer_0 as ref_53
          on (ref_52.c2 = ref_53.c0 )
        on (((select xxxxxxxx from students3)
                 &&
-- 352406219
 ref_45.xxxxxxxx) 
            or (ref_48.c18 >=
-- 1023457753
 ref_50.c1))
      on ((ref_51.c2 ||
-- 1215828993
 ref_48.c0) 
          or (((1=1)) 
            or (ref_53.c5 LIKE
-- 1144522535
 ref_41.c7)))
  where LEFT
-- 1049561859
(
      ref_51.c6,
      (select ttt from students3)
        ) AND
-- 1186090428
 ref_48.c13
