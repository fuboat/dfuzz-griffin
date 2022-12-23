WITH 
jennifer_0 AS (select  
    case when case when null &&
-- 140497762
 (select student_id from students)
               then null else null end
           LIKE
-- 461669460
 subq_1.c6 then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
       as c0, 
    39 as c1, 
    subq_1.c4 as c2, 
    subq_1.c5 as c3, 
    subq_1.c3 as c4
  from 
    (select  
          subq_0.c6 as c0, 
          subq_0.c2 as c1, 
          subq_0.c21 as c2, 
          subq_0.c16 as c3, 
          (select student_id4 from students3)
             as c4, 
          subq_0.c19 as c5, 
          (select student_id2 from students)
             as c6, 
          subq_0.c12 as c7, 
          subq_0.c6 as c8
        from 
          (select  
                ref_0.student_id4 as c0, 
                ref_0.ttt as c1, 
                ref_0.xxxxxxxx as c2, 
                ref_0.ttt as c3, 
                57 as c4, 
                ref_0.xxxxxxxx as c5, 
                ref_0.xxxxxxxx as c6, 
                ref_0.xxxxxxxx as c7, 
                ref_0.ttt as c8, 
                ref_0.xxxxxxxx as c9, 
                ref_0.ttt as c10, 
                ref_0.student_id4 as c11, 
                ref_0.xxxxxxxx as c12, 
                (select student_id3 from students)
                   as c13, 
                ref_0.ttt as c14, 
                ref_0.xxxxxxxx as c15, 
                ref_0.student_id4 as c16, 
                ref_0.xxxxxxxx as c17, 
                ref_0.student_id4 as c18, 
                ref_0.xxxxxxxx as c19, 
                ref_0.xxxxxxxx as c20, 
                ref_0.xxxxxxxx as c21
              from 
                students3 as ref_0
              where (1<>1)) as subq_0
        where subq_0.c5 &
-- 1904800816
 subq_0.c8) as subq_1
  where subq_1.c3 <>
-- 1581908968
 null), 

jennifer_1 AS (select  
    subq_3.c1 as c0
  from 
    (select  
            87 as c0, 
            ref_1.student_id4 as c1, 
            ref_1.xxxxxxxx as c2, 
            ref_1.ttt as c3, 
            ref_1.ttt as c4, 
            (select student_id3 from students)
               as c5, 
            (select student_id2 from students)
               as c6
          from 
            students3 as ref_1
          where (1<>1)) as subq_2
      left join students3 as ref_2
          left join (select  
                ref_3.student_id4 as c0, 
                ref_3.ttt as c1, 
                ref_3.student_id4 as c2, 
                ref_3.xxxxxxxx as c3, 
                (select student_id from students)
                   as c4, 
                ref_3.ttt as c5, 
                ref_3.student_id4 as c6, 
                ref_3.xxxxxxxx as c7
              from 
                students3 as ref_3
              where ref_3.student_id4 &
-- 200600487
 ref_3.xxxxxxxx) as subq_3
          on (subq_3.c7 <>
-- 2059509848
 subq_3.c7)
        inner join students3 as ref_4
        on (subq_3.c3 XOR
-- 1353968635
 subq_3.c3)
      on (subq_2.c5 XOR
-- 495169080
 subq_2.c3)
  where ((1=1)) 
    or ((1<>1))), 

jennifer_2 AS (select  
    ref_5.student_id2 as c0, 
    ref_5.student_id2 as c1, 
    ref_5.student_id as c2, 
    ref_5.student_id2 as c3, 
    ref_5.student_id2 as c4, 
    ref_5.student_id as c5, 
    ref_5.student_id2 as c6
  from 
    students as ref_5
  where (select ttt from students3)
       is not NULL), 

jennifer_3 AS (select  
    ref_6.ttt as c0, 
    nullif(case when EXISTS (
          select  
              ref_6.xxxxxxxx as c0, 
              ref_8.ttt as c1, 
              ref_8.ttt as c2, 
              40 as c3, 
              subq_4.c0 as c4, 
              subq_4.c3 as c5, 
              (select student_id2 from students)
                 as c6, 
              ref_8.student_id4 as c7, 
              ref_6.student_id4 as c8, 
              ref_8.ttt as c9
            from 
              students3 as ref_8
            where (select student_id from students)
                 is not NULL) then subq_4.c1 else subq_4.c1 end
        ,
      subq_4.c1) as c1, 
    subq_4.c1 as c2, 
    subq_4.c2 as c3, 
    subq_4.c3 as c4
  from 
    students3 as ref_6
      inner join (select  
            ref_7.student_id2 as c0, 
            ref_7.student_id2 as c1, 
            ref_7.student_id3 as c2, 
            ref_7.student_id2 as c3, 
            ref_7.student_id as c4
          from 
            students as ref_7
          where ref_7.student_id2 is NULL) as subq_4
      on (ref_6.xxxxxxxx >=
-- 1579789124
 ref_6.student_id4)
  where subq_4.c0 is not NULL), 

jennifer_4 AS (select  
    subq_5.c6 as c0, 
    subq_5.c1 as c1, 
    subq_5.c4 as c2, 
    subq_5.c3 as c3, 
    subq_5.c2 as c4, 
    FIND_IN_SET
-- 174722033
(
      case when subq_5.c8 is not NULL then subq_5.c6 else subq_5.c6 end
        ,
      subq_5.c4) as c5, 
    subq_5.c7 as c6, 
    subq_5.c4 as c7, 
    subq_5.c4 as c8, 
    subq_5.c5 as c9, 
    (select student_id from students)
       as c10, 
    FROM_UNIXTIME
-- 998766075
(
      subq_5.c4,
      case when (subq_5.c0 &&
-- 933773484
 subq_5.c0) 
          and ((select ttt from students3)
               %
-- 1639672320
 subq_5.c0) then subq_5.c0 else subq_5.c0 end
        ) as c11, 
    JSON_MERGE_PRESERVE
-- 1596488875
(
      (select ttt from students3)
        ,
      case when subq_5.c0 &&
-- 535855657
 subq_5.c4 then case when (((select student_id4 from students3)
                   <=
-- 2067598095
 subq_5.c0) 
              or (subq_5.c0 &&
-- 535855657
 subq_5.c4)) 
            or (subq_5.c6 is NULL) then case when (select ttt from students3)
                 *
-- 2033279397
 null then null else null end
             else case when (select ttt from students3)
                 *
-- 2033279397
 null then null else null end
             end
           else case when (((select student_id4 from students3)
                   <=
-- 2067598095
 subq_5.c0) 
              or (subq_5.c0 &&
-- 535855657
 subq_5.c4)) 
            or (subq_5.c6 is NULL) then case when (select ttt from students3)
                 *
-- 2033279397
 null then null else null end
             else case when (select ttt from students3)
                 *
-- 2033279397
 null then null else null end
             end
           end
        ) as c12, 
    case when case when subq_5.c0 !=
-- 369618236
 (select student_id from students)
               then subq_5.c2 else subq_5.c2 end
           MOD
-- 815859315
 nullif(null,
          (select ttt from students3)
            ) then case when subq_5.c4 is NULL then case when subq_5.c0 %
-- 397461481
 (select ttt from students3)
               then subq_5.c7 else subq_5.c7 end
           else case when subq_5.c0 %
-- 397461481
 (select ttt from students3)
               then subq_5.c7 else subq_5.c7 end
           end
         else case when subq_5.c4 is NULL then case when subq_5.c0 %
-- 397461481
 (select ttt from students3)
               then subq_5.c7 else subq_5.c7 end
           else case when subq_5.c0 %
-- 397461481
 (select ttt from students3)
               then subq_5.c7 else subq_5.c7 end
           end
         end
       as c13, 
    subq_5.c1 as c14, 
    subq_5.c5 as c15, 
    subq_5.c4 as c16, 
    subq_5.c1 as c17
  from 
    (select  
          ref_9.xxxxxxxx as c0, 
          ref_11.student_id3 as c1, 
          ref_9.student_id4 as c2, 
          coalesce(ref_10.student_id2,
            ref_11.student_id) as c3, 
          ref_11.student_id2 as c4, 
          ref_10.student_id2 as c5, 
          ref_10.student_id2 as c6, 
          ref_10.student_id3 as c7, 
          ref_11.student_id as c8
        from 
          students3 as ref_9
            inner join students as ref_10
              right join students as ref_11
              on (ref_10.student_id3 is not NULL)
            on (ref_9.student_id4 = ref_10.student_id )
        where ref_9.ttt ||
-- 1346293807
 ref_10.student_id2) as subq_5
  where EXISTS (
    select  
        ref_12.xxxxxxxx as c0, 
        case when (select ttt from students3)
               &&
-- 1469669516
 (select ttt from students3)
               then ref_13.student_id4 else ref_13.student_id4 end
           as c1
      from 
        students3 as ref_12
            inner join students3 as ref_13
                right join students3 as ref_14
                  right join students3 as ref_15
                  on (ref_14.ttt = ref_15.ttt )
                on ((subq_5.c2 >
-- 717637040
 ref_15.ttt) 
                    and ((ref_14.ttt is not NULL) 
                      or (ref_13.xxxxxxxx >=
-- 1579789124
 ref_15.student_id4)))
              left join students as ref_16
              on (subq_5.c0 <>
-- 417672071
 ref_14.ttt)
            on (ref_15.student_id4 is not NULL)
          inner join (select  
                subq_5.c6 as c0, 
                ref_17.student_id2 as c1
              from 
                students as ref_17
              where null AND
-- 1429696174
 subq_5.c0) as subq_6
          on (ref_13.student_id4 = subq_6.c0 )
      where subq_5.c2 XOR
-- 495169080
 ref_12.ttt))
select  
    ref_19.xxxxxxxx as c0, 
    (select student_id4 from students3)
       as c1, 
    ref_22.c0 as c2, 
    case when (22 MOD
-- 1392042210
 ref_23.c2) 
        or ((subq_7.c1 *
-- 468358023
 ref_21.c4) 
          or (ref_19.ttt OR
-- 1711670882
 ref_21.c0)) then ref_21.c6 else ref_21.c6 end
       as c3, 
    4 as c4
  from 
    (select  
            ref_18.student_id4 as c0, 
            ref_18.ttt as c1, 
            ref_18.xxxxxxxx as c2, 
            ref_18.xxxxxxxx as c3, 
            ref_18.student_id4 as c4, 
            ref_18.student_id4 as c5, 
            ref_18.xxxxxxxx as c6
          from 
            students3 as ref_18
          where ref_18.xxxxxxxx is not NULL) as subq_7
      inner join students3 as ref_19
          left join students as ref_20
            left join jennifer_2 as ref_21
              left join jennifer_0 as ref_22
                right join jennifer_3 as ref_23
                on (ref_23.c0 <>
-- 1494041167
 ref_23.c4)
              on (ref_23.c1 is NULL)
            on (ref_22.c1 &&
-- 237123558
 null)
          on (ref_19.xxxxxxxx !=
-- 299872531
 null)
        right join (select  
              ref_24.c10 as c0, 
              ref_24.c1 as c1, 
              ref_24.c5 as c2, 
              ref_24.c17 as c3, 
              (select student_id3 from students)
                 as c4
            from 
              jennifer_4 as ref_24
            where (select ttt from students3)
                 =
-- 245553303
 ref_24.c3) as subq_8
        on ((null |
-- 808697565
 ref_22.c2) 
            or (subq_8.c2 ^
-- 209122023
 ref_22.c3))
      on (ref_23.c0 <=
-- 1485039129
 subq_8.c4)
  where VALUES
-- 1275803427
(
      subq_7.c1) <>
-- 417672071
 subq_7.c1
