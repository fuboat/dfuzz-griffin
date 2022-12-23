WITH 
jennifer_0 AS (select  
    34 as c0, 
    ref_3.student_id4 as c1, 
    ref_0.student_id as c2, 
    JSON_ARRAY
-- 259605843
(
      ref_5.xxxxxxxx) as c3
  from 
    students as ref_0
            right join students3 as ref_1
                inner join students as ref_2
                on ((1<>1))
              inner join students3 as ref_3
              on (ref_1.student_id4 OR
-- 1981451587
 ref_2.student_id3)
            on (((ref_3.xxxxxxxx &&
-- 527083155
 ref_3.ttt) 
                  and (ref_1.xxxxxxxx |
-- 1544378032
 ref_3.ttt)) 
                or (null <
-- 1398104335
 ref_3.xxxxxxxx))
          left join students as ref_4
          on ((ref_1.ttt <>
-- 1002934134
 33) 
              and (ref_0.student_id2 is not NULL))
        left join students3 as ref_5
          inner join students as ref_6
          on (ref_5.student_id4 = ref_6.student_id )
        on (ref_0.student_id3 = ref_6.student_id )
      inner join (select  
            ref_7.ttt as c0, 
            ref_7.ttt as c1
          from 
            students3 as ref_7
          where ref_7.xxxxxxxx MOD
-- 263281188
 ref_7.xxxxxxxx) as subq_0
      on (ref_3.ttt MOD
-- 875147163
 ref_4.student_id2)
  where ref_1.ttt AND
-- 645112812
 subq_0.c1), 

jennifer_1 AS (select  
    subq_1.c9 as c0, 
    case when EXISTS (
        select  
            subq_1.c8 as c0, 
            subq_1.c0 as c1
          from 
            students as ref_9
          where null !=
-- 1379931497
 subq_1.c8) then subq_1.c6 else subq_1.c6 end
       as c1, 
    subq_1.c1 as c2, 
    (select student_id3 from students)
       as c3
  from 
    (select  
          ref_8.student_id2 as c0, 
          ref_8.student_id2 as c1, 
          ref_8.student_id2 as c2, 
          ref_8.student_id2 as c3, 
          ref_8.student_id3 as c4, 
          ref_8.student_id2 as c5, 
          ref_8.student_id2 as c6, 
          ref_8.student_id2 as c7, 
          76 as c8, 
          ref_8.student_id3 as c9
        from 
          students as ref_8
        where ref_8.student_id3 is not NULL) as subq_1
  where (select ttt from students3)
       |
-- 1084258597
 case when subq_1.c3 =
-- 2014020105
 case when subq_1.c6 is NULL then subq_1.c9 else subq_1.c9 end
           then case when (((1=1)) 
            or ((subq_1.c3 ||
-- 1270820277
 subq_1.c8) 
              and (null <
-- 1469055179
 null))) 
          or (null !=
-- 1382717965
 (select ttt from students3)
              ) then (select ttt from students3)
           else (select ttt from students3)
           end
         else case when (((1=1)) 
            or ((subq_1.c3 ||
-- 1270820277
 subq_1.c8) 
              and (null <
-- 1469055179
 null))) 
          or (null !=
-- 1382717965
 (select ttt from students3)
              ) then (select ttt from students3)
           else (select ttt from students3)
           end
         end
      ), 

jennifer_2 AS (select  
    ref_14.student_id as c0, 
    ref_11.student_id4 as c1
  from 
    students as ref_10
        inner join students3 as ref_11
              inner join students3 as ref_12
              on (ref_12.student_id4 LIKE
-- 1159079237
 ref_12.ttt)
            inner join students3 as ref_13
            on (((ref_13.student_id4 <>
-- 260583252
 ref_11.ttt) 
                  or (ref_12.ttt &
-- 331053297
 ref_12.student_id4)) 
                or ((1<>1)))
          inner join students as ref_14
            right join students as ref_15
            on (ref_14.student_id2 is not NULL)
          on (ref_14.student_id3 is NULL)
        on (ref_11.xxxxxxxx |
-- 1544378032
 ref_11.ttt)
      inner join (select  
            ref_16.student_id4 as c0, 
            ref_16.student_id4 as c1, 
            ref_16.xxxxxxxx as c2
          from 
            students3 as ref_16
          where (1<>1)) as subq_2
      on (null OR
-- 1671196046
 BIT_COUNT
-- 1701764957
(
            ref_11.ttt))
  where subq_2.c2 |
-- 1544378032
 ref_13.ttt), 

jennifer_3 AS (select  
    subq_3.c0 as c0, 
    subq_3.c1 as c1, 
    BIN
-- 45075106
(
      subq_3.c0) as c2, 
    subq_3.c2 as c3, 
    82 as c4
  from 
    (select  
          ref_19.xxxxxxxx as c0, 
          ref_19.ttt as c1, 
          ref_20.student_id as c2, 
          case when ((ref_19.xxxxxxxx <=
-- 1845827372
 ref_17.xxxxxxxx) 
                and (ref_17.ttt <>
-- 2022102749
 ref_19.xxxxxxxx)) 
              or (85 <=
-- 285884625
 ref_19.student_id4) then 37 else 37 end
             as c3, 
          ref_18.student_id3 as c4
        from 
          students3 as ref_17
              left join students as ref_18
              on (ref_17.student_id4 = ref_18.student_id )
            inner join students3 as ref_19
              inner join students as ref_20
              on (ref_19.student_id4 = ref_20.student_id )
            on (ref_17.xxxxxxxx = ref_19.xxxxxxxx )
        where ref_19.ttt ||
-- 314219929
 ref_20.student_id3) as subq_3
  where (1=1)), 

jennifer_4 AS (select  
    case when ref_21.xxxxxxxx <=
-- 592164090
 null then least
-- 166414489
(
        (select ttt from students3)
          ,
        ref_21.ttt) else least
-- 166414489
(
        (select ttt from students3)
          ,
        ref_21.ttt) end
       as c0, 
    ref_21.student_id4 as c1, 
    ref_21.student_id4 as c2, 
    coalesce(ref_21.ttt,
      coalesce((select ttt from students3)
          ,
        ref_21.ttt)) as c3, 
    ref_21.xxxxxxxx as c4, 
    nullif(ref_21.ttt,
      nullif(ref_21.ttt,
        ref_21.ttt)) as c5, 
    ref_21.student_id4 as c6
  from 
    students3 as ref_21
  where ref_21.ttt >=
-- 1741886670
 ref_21.student_id4), 

jennifer_5 AS (select  
    ref_28.xxxxxxxx as c0, 
    ref_28.xxxxxxxx as c1, 
    nullif(coalesce(ref_25.xxxxxxxx,
        ref_25.xxxxxxxx),
      ref_27.xxxxxxxx) as c2
  from 
    students as ref_22
      inner join students as ref_23
            left join students as ref_24
            on ((1<>1))
          left join students3 as ref_25
              inner join students as ref_26
                right join students3 as ref_27
                on (ref_27.student_id4 AND
-- 1178328378
 29)
              on (ref_25.student_id4 = ref_27.student_id4 )
            inner join students3 as ref_28
            on (ref_27.xxxxxxxx = ref_28.xxxxxxxx )
          on ((select ttt from students3)
                 %
-- 1954882014
 ref_23.student_id)
        right join students as ref_29
        on (ref_29.student_id3 ||
-- 1316988559
 ref_25.ttt)
      on (ref_28.ttt &
-- 1920083750
 ref_28.xxxxxxxx)
  where log
-- 1141665067
(
      WEEKOFYEAR
-- 1534525213
(
        ref_29.student_id),
      case when case when ref_29.student_id2 is not NULL then ref_27.ttt else ref_27.ttt end
             MOD
-- 1030397210
 ref_27.xxxxxxxx then JSON_OBJECT
-- 828527324
(
          ref_27.ttt,
          ref_27.ttt) else JSON_OBJECT
-- 828527324
(
          ref_27.ttt,
          ref_27.ttt) end
        ) <=
-- 1505188091
 ref_28.ttt)
select  
    subq_4.c10 as c0, 
    subq_4.c5 as c1, 
    subq_4.c2 as c2, 
    subq_4.c13 as c3, 
    subq_4.c6 as c4, 
    subq_4.c17 as c5, 
    case when EXISTS (
        select  
            ref_33.c0 as c0, 
            ref_33.c0 as c1, 
            subq_4.c11 as c2, 
            subq_4.c16 as c3
          from 
            jennifer_5 as ref_33
          where subq_4.c1 &
-- 1779165525
 (select xxxxxxxx from students3)
              ) then subq_4.c16 else subq_4.c16 end
       as c6, 
    subq_4.c1 as c7, 
    75 as c8, 
    subq_4.c5 as c9, 
    (select ttt from students3)
       as c10, 
    subq_4.c6 as c11, 
    subq_4.c7 as c12, 
    subq_4.c17 as c13, 
    subq_4.c14 as c14
  from 
    (select  
          ref_30.c2 as c0, 
          ref_30.c1 as c1, 
          ref_30.c3 as c2, 
          ref_30.c2 as c3, 
          ref_31.student_id2 as c4, 
          TIMESTAMP
-- 1531992554
(
            ref_31.student_id,
            (select ttt from students3)
              ) as c5, 
          ref_30.c3 as c6, 
          ref_32.c1 as c7, 
          ref_31.student_id2 as c8, 
          ref_30.c1 as c9, 
          nullif(ref_32.c3,
            ref_31.student_id2) as c10, 
          ref_31.student_id3 as c11, 
          ref_30.c1 as c12, 
          ref_31.student_id2 as c13, 
          ref_32.c0 as c14, 
          ref_32.c1 as c15, 
          ref_32.c3 as c16, 
          ref_32.c1 as c17
        from 
          jennifer_0 as ref_30
              left join students as ref_31
              on (ref_30.c3 XOR
-- 7297277
 (select xxxxxxxx from students3)
                    )
            left join jennifer_0 as ref_32
            on (((null =
-- 1224406045
 null) 
                  or (((select ttt from students3)
                         =
-- 1875036381
 ref_31.student_id) 
                    or (null <>
-- 1721446521
 (select xxxxxxxx from students3)
                        ))) 
                and (ref_31.student_id2 is not NULL))
        where VALUES
-- 1686634414
(
            ref_31.student_id) >=
-- 1741886670
 (select student_id4 from students3)
            ) as subq_4
  where subq_4.c13 !=
-- 176989207
 (select ttt from students3)
      
