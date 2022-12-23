WITH 
jennifer_0 AS (select  
    coalesce(subq_0.c8,
      null) as c0
  from 
    (select  
          ref_0.ttt as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.student_id4 as c2, 
          ref_2.ttt as c3, 
          57 as c4, 
          ref_1.xxxxxxxx as c5, 
          39 as c6, 
          ref_1.ttt as c7, 
          ref_0.ttt as c8, 
          ref_0.ttt as c9
        from 
          students3 as ref_0
              left join students3 as ref_1
              on ((1<>1))
            left join students3 as ref_2
            on (ref_0.ttt =
-- 1469269022
 ref_0.ttt)
        where ref_2.student_id4 &&
-- 79854224
 ref_0.ttt) as subq_0
  where EXISTS (
    select  
        subq_0.c2 as c0, 
        subq_0.c9 as c1
      from 
        students as ref_3
      where subq_0.c1 is not NULL)), 

jennifer_1 AS (select  
    subq_1.c2 as c0, 
    subq_2.c0 as c1, 
    subq_2.c5 as c2, 
    subq_1.c2 as c3, 
    subq_1.c2 as c4, 
    subq_2.c0 as c5, 
    SPACE
-- 584919770
(
      subq_2.c1) as c6, 
    34 as c7, 
    VALUES
-- 1220637267
(
      subq_1.c2) as c8
  from 
    (select  
            ref_4.xxxxxxxx as c0, 
            ref_4.student_id4 as c1, 
            ref_4.xxxxxxxx as c2
          from 
            students3 as ref_4
          where ref_4.student_id4 MOD
-- 436877981
 ref_4.xxxxxxxx) as subq_1
      inner join (select  
            ref_5.student_id2 as c0, 
            ref_5.student_id as c1, 
            ref_6.student_id4 as c2, 
            ref_5.student_id2 as c3, 
            ref_6.xxxxxxxx as c4, 
            ref_5.student_id as c5
          from 
            students as ref_5
              inner join students3 as ref_6
              on ((1=1))
          where ((((ref_5.student_id <=
-- 1456549611
 ref_6.ttt) 
                  or ((1=1))) 
                or (EXISTS (
                  select  
                      ref_7.student_id3 as c0
                    from 
                      students as ref_7
                    where ref_6.ttt OR
-- 1765800805
 ref_6.ttt))) 
              and (ref_6.xxxxxxxx <>
-- 1299302580
 ref_6.xxxxxxxx)) 
            or (ref_6.xxxxxxxx <>
-- 2140735740
 ref_5.student_id)) as subq_2
      on (subq_1.c0 ||
-- 176802398
 subq_2.c4)
  where (1=1)), 

jennifer_2 AS (select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1, 
    ref_9.ttt as c2, 
    subq_3.c1 as c3, 
    subq_3.c0 as c4, 
    subq_3.c1 as c5, 
    ref_8.student_id4 as c6, 
    subq_3.c1 as c7, 
    JSON_ARRAY
-- 1645753768
(
      coalesce(ref_8.ttt,
        ref_8.ttt),
      ref_9.xxxxxxxx) as c8, 
    ref_8.student_id4 as c9, 
    ref_9.ttt as c10, 
    69 as c11, 
    ref_8.xxxxxxxx as c12
  from 
    students3 as ref_8
        right join students3 as ref_9
        on ((ref_9.xxxxxxxx ^
-- 261360755
 null) 
            or (ref_9.ttt !=
-- 1802148194
 ref_8.xxxxxxxx))
      inner join (select  
            ref_11.student_id2 as c0, 
            ref_11.student_id as c1
          from 
            students3 as ref_10
              inner join students as ref_11
                inner join students as ref_12
                on (ref_11.student_id2 &&
-- 1470490118
 null)
              on (ref_10.ttt /
-- 356314592
 ref_10.xxxxxxxx)
          where 62 XOR
-- 232970514
 null) as subq_3
      on (ref_8.student_id4 *
-- 816664702
 (select ttt from students3)
            )
  where subq_3.c1 is NULL), 

jennifer_3 AS (select  
    coalesce(subq_4.c0,
      subq_4.c2) as c0, 
    subq_4.c1 as c1
  from 
    (select  
          ref_13.student_id as c0, 
          ref_13.student_id as c1, 
          ref_13.student_id as c2
        from 
          students as ref_13
        where coalesce(null,
            (select ttt from students3)
              ) >
-- 1228015056
 (select xxxxxxxx from students3)
            ) as subq_4
  where null >=
-- 1697538877
 case when 21 <
-- 1425530777
 null then nullif(TIMESTAMP
-- 432192934
(
          null),
        null) else nullif(TIMESTAMP
-- 432192934
(
          null),
        null) end
      ), 

jennifer_4 AS (select  
    subq_5.c12 as c0, 
    subq_5.c4 as c1, 
    case when (subq_5.c10 is NULL) 
        or (subq_5.c2 <>
-- 580149776
 subq_5.c2) then subq_5.c2 else subq_5.c2 end
       as c2, 
    (select student_id4 from students3)
       as c3, 
    subq_5.c12 as c4, 
    subq_5.c1 as c5
  from 
    (select  
          ref_14.ttt as c0, 
          ref_14.student_id4 as c1, 
          ref_14.ttt as c2, 
          ref_14.ttt as c3, 
          ref_14.xxxxxxxx as c4, 
          ref_14.xxxxxxxx as c5, 
          ref_14.xxxxxxxx as c6, 
          ref_14.student_id4 as c7, 
          ref_14.student_id4 as c8, 
          ref_14.ttt as c9, 
          (select xxxxxxxx from students3)
             as c10, 
          ref_14.student_id4 as c11, 
          ref_14.student_id4 as c12
        from 
          students3 as ref_14
        where null &&
-- 935871402
 ref_14.student_id4) as subq_5
  where null MOD
-- 380591486
 subq_5.c3), 

jennifer_5 AS (select  
    ref_15.student_id3 as c0, 
    ref_15.student_id3 as c1, 
    ref_15.student_id2 as c2, 
    ref_15.student_id as c3, 
    45 as c4, 
    33 as c5, 
    ref_15.student_id3 as c6
  from 
    students as ref_15
  where ref_15.student_id3 ^
-- 799009241
 ref_15.student_id2), 

jennifer_6 AS (select  
    subq_6.c0 as c0, 
    ref_19.ttt as c1, 
    (select student_id2 from students)
       as c2, 
    nullif(subq_6.c0,
      ref_19.student_id4) as c3, 
    ref_19.xxxxxxxx as c4, 
    subq_6.c2 as c5, 
    UNCOMPRESS
-- 250090987
(
      ref_19.xxxxxxxx) as c6, 
    ref_19.ttt as c7, 
    ref_19.xxxxxxxx as c8, 
    subq_6.c2 as c9, 
    case when ref_19.xxxxxxxx %
-- 1133126168
 null then (select ttt from students3)
         else (select ttt from students3)
         end
       as c10, 
    20 as c11, 
    subq_6.c0 as c12
  from 
    (select  
            ref_18.student_id as c0, 
            ref_17.student_id3 as c1, 
            ref_18.student_id2 as c2
          from 
            students as ref_16
              right join students as ref_17
                right join students as ref_18
                on (null *
-- 939183393
 (select ttt from students3)
                      )
              on (ref_17.student_id is NULL)
          where ref_16.student_id3 <
-- 1425530777
 (select ttt from students3)
              ) as subq_6
      right join students3 as ref_19
      on (((1<>1)) 
          and (subq_6.c1 <>
-- 1944644439
 ref_19.xxxxxxxx))
  where ref_19.xxxxxxxx ||
-- 977992238
 coalesce(ref_19.student_id4,
      LEFT
-- 494711873
(
        ref_19.student_id4,
        ref_19.ttt))), 

jennifer_7 AS (select  
    subq_7.c3 as c0, 
    subq_7.c3 as c1, 
    subq_7.c0 as c2, 
    subq_7.c2 as c3, 
    subq_7.c0 as c4, 
    subq_7.c1 as c5, 
    33 as c6, 
    subq_7.c0 as c7, 
    subq_7.c1 as c8, 
    subq_7.c0 as c9
  from 
    (select  
          ref_20.xxxxxxxx as c0, 
          ref_20.student_id4 as c1, 
          ref_20.ttt as c2, 
          (select student_id4 from students3)
             as c3
        from 
          students3 as ref_20
        where (1<>1)) as subq_7
  where ((subq_7.c2 <>
-- 580149776
 subq_7.c2) 
      or ((1=1))) 
    and (subq_7.c2 MOD
-- 1669165879
 subq_7.c0))
select  
    subq_8.c1 as c0, 
    case when (1=1) then subq_8.c2 else subq_8.c2 end
       as c1, 
    subq_8.c2 as c2, 
    subq_8.c3 as c3, 
    subq_8.c2 as c4, 
    subq_8.c2 as c5, 
    subq_8.c3 as c6, 
    coalesce(subq_8.c2,
      subq_8.c2) as c7
  from 
    (select  
          ref_21.c0 as c0, 
          (select ttt from students3)
             as c1, 
          ref_24.c5 as c2, 
          ref_25.c2 as c3
        from 
          jennifer_0 as ref_21
                right join students3 as ref_22
                on ((((1=1)) 
                      or (ref_21.c0 is not NULL)) 
                    and (ref_22.student_id4 <=
-- 1456549611
 ref_22.ttt))
              right join students3 as ref_23
              on (ref_22.xxxxxxxx &&
-- 1475160574
 ref_23.xxxxxxxx)
            right join jennifer_4 as ref_24
              left join jennifer_4 as ref_25
              on ((ref_24.c4 =
-- 1340051498
 ref_24.c1) 
                  and ((ref_24.c5 is not NULL) 
                    and (ref_24.c1 LIKE
-- 842898927
 ref_25.c2)))
            on ((1<>1))
        where (EXISTS (
            select  
                (select ttt from students3)
                   as c0, 
                ref_23.student_id4 as c1, 
                ref_23.student_id4 as c2, 
                ref_24.c5 as c3, 
                ref_26.c4 as c4
              from 
                jennifer_4 as ref_26
                  right join jennifer_5 as ref_27
                  on (ref_26.c4 = ref_27.c0 )
              where ref_26.c5 %
-- 1395668112
 ref_26.c2)) 
          or ((1=1))) as subq_8
  where VALUES
-- 145760099
(
      subq_8.c2) /
-- 1635051986
 subq_8.c3
