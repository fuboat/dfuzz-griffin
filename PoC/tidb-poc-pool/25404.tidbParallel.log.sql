WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0, 
    ref_0.student_id as c1, 
    ref_0.student_id as c2, 
    ref_0.student_id2 as c3, 
    ref_0.student_id as c4, 
    ref_0.student_id2 as c5, 
    ref_0.student_id2 as c6, 
    ref_0.student_id as c7, 
    (select student_id from students)
       as c8
  from 
    students as ref_0
  where ((select xxxxxxxx from students3)
         *
-- 269441500
 null) 
    or ((ref_0.student_id is not NULL) 
      and (null %
-- 42999170
 TIMESTAMP
-- 2130324323
(
          ref_0.student_id)))), 

jennifer_1 AS (select  
    subq_0.c1 as c0, 
    subq_0.c3 as c1, 
    subq_0.c2 as c2, 
    subq_0.c6 as c3, 
    subq_0.c3 as c4, 
    subq_0.c6 as c5, 
    subq_0.c1 as c6, 
    subq_0.c6 as c7, 
    subq_0.c2 as c8, 
    subq_0.c6 as c9, 
    subq_0.c0 as c10, 
    subq_0.c1 as c11, 
    subq_0.c3 as c12, 
    subq_0.c1 as c13, 
    coalesce(subq_0.c4,
      subq_0.c0) as c14, 
    subq_0.c0 as c15, 
    subq_0.c0 as c16, 
    subq_0.c1 as c17, 
    subq_0.c6 as c18, 
    subq_0.c6 as c19, 
    subq_0.c2 as c20, 
    case when (1=1) then subq_0.c2 else subq_0.c2 end
       as c21, 
    subq_0.c0 as c22, 
    subq_0.c0 as c23, 
    nullif(subq_0.c0,
      subq_0.c5) as c24, 
    subq_0.c6 as c25, 
    34 as c26, 
    subq_0.c1 as c27, 
    subq_0.c5 as c28, 
    subq_0.c4 as c29, 
    (select student_id from students)
       as c30, 
    case when subq_0.c1 is NULL then subq_0.c5 else subq_0.c5 end
       as c31, 
    subq_0.c4 as c32, 
    19 as c33, 
    subq_0.c0 as c34, 
    MAKEDATE
-- 826782912
(
      case when ((1=1)) 
          and (null &
-- 463480570
 (select xxxxxxxx from students3)
              ) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      subq_0.c5) as c35
  from 
    (select  
          63 as c0, 
          ref_1.student_id as c1, 
          (select student_id4 from students3)
             as c2, 
          ref_1.student_id3 as c3, 
          ref_1.student_id2 as c4, 
          ref_1.student_id2 as c5, 
          ref_1.student_id as c6
        from 
          students as ref_1
        where ref_1.student_id MOD
-- 1433102829
 ref_1.student_id) as subq_0
  where (select student_id from students)
       <>
-- 1472713773
 (select xxxxxxxx from students3)
      ), 

jennifer_2 AS (select  
    73 as c0, 
    ref_7.student_id3 as c1, 
    ref_3.student_id2 as c2
  from 
    students as ref_2
          inner join students as ref_3
          on (ref_3.student_id2 is not NULL)
        inner join (select  
                (select xxxxxxxx from students3)
                   as c0, 
                ref_4.student_id3 as c1, 
                ref_4.student_id as c2, 
                (select student_id2 from students)
                   as c3, 
                ref_4.student_id as c4, 
                95 as c5, 
                ref_4.student_id as c6, 
                ref_4.student_id as c7, 
                ref_4.student_id3 as c8, 
                ref_4.student_id3 as c9, 
                ref_4.student_id2 as c10, 
                ref_4.student_id3 as c11, 
                (select student_id3 from students)
                   as c12, 
                ref_4.student_id2 as c13, 
                ref_4.student_id2 as c14, 
                ref_4.student_id as c15, 
                ref_4.student_id as c16
              from 
                students as ref_4
              where (select ttt from students3)
                   <>
-- 1273911899
 (select ttt from students3)
                  ) as subq_1
          inner join students as ref_5
              inner join students as ref_6
                inner join students as ref_7
                on (ref_6.student_id is not NULL)
              on (ref_5.student_id3 =
-- 476667372
 ref_7.student_id3)
            inner join students as ref_8
                right join students3 as ref_9
                on (ref_9.ttt <>
-- 619290071
 (select student_id4 from students3)
                      )
              left join students3 as ref_10
              on (ref_9.ttt = ref_10.ttt )
            on (((ref_7.student_id <=
-- 1590079444
 ref_10.xxxxxxxx) 
                  or (ref_6.student_id MOD
-- 1841585795
 (select ttt from students3)
                      )) 
                and (ref_5.student_id3 ^
-- 1645933681
 ref_10.xxxxxxxx))
          on (subq_1.c5 = ref_10.student_id4 )
        on ((ref_10.ttt *
-- 112805732
 subq_1.c14) 
            or (subq_1.c0 |
-- 786039021
 ref_10.xxxxxxxx))
      right join students as ref_11
      on (subq_1.c16 ||
-- 1344593499
 ref_10.ttt)
  where ((VALUES
-- 1189852888
(
          ref_9.ttt) AND
-- 767066249
 subq_1.c4) 
      and (ref_9.xxxxxxxx is not NULL)) 
    or (ref_10.xxxxxxxx =
-- 719346228
 98)), 

jennifer_3 AS (select  
    case when coalesce(case when (1<>1) then null else null end
            ,
          case when (((select xxxxxxxx from students3)
                     &
-- 1843993368
 (select ttt from students3)
                    ) 
                and ((select student_id2 from students)
                     is NULL)) 
              and (32 MOD
-- 1433102829
 ref_12.student_id) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) <
-- 243268139
 (select ttt from students3)
           then ref_12.student_id else ref_12.student_id end
       as c0, 
    ref_12.student_id3 as c1, 
    ref_12.student_id3 as c2, 
    ref_12.student_id3 as c3, 
    ref_12.student_id as c4
  from 
    students as ref_12
  where null OR
-- 1281830857
 case when ((1=1)) 
        and (JSON_MERGE_PATCH
-- 1080502308
(
            ref_12.student_id3,
            ref_12.student_id2) /
-- 76065818
 null) then case when (1<>1) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when (1<>1) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
      )
select  
    ABS
-- 1617876982
(
      ref_23.ttt) as c0, 
    ref_14.c8 as c1
  from 
    jennifer_3 as ref_13
              left join jennifer_0 as ref_14
              on (null =
-- 719346228
 ref_14.c7)
            inner join students as ref_15
              right join students as ref_16
              on (ref_15.student_id = ref_16.student_id )
            on (ref_14.c2 <
-- 496987743
 (select ttt from students3)
                  )
          inner join jennifer_0 as ref_17
            inner join jennifer_3 as ref_18
            on (null <=
-- 1335354340
 null)
          on (ref_14.c5 >=
-- 1411154259
 ref_16.student_id3)
        right join jennifer_2 as ref_19
        on (((select xxxxxxxx from students3)
                 ||
-- 1319041805
 null) 
            and ((ref_13.c2 is not NULL) 
              or (ref_13.c3 is not NULL)))
      inner join jennifer_3 as ref_20
            left join students as ref_21
            on ((select student_id from students)
                   |
-- 1204462951
 null)
          inner join (select  
                ref_22.c8 as c0, 
                ref_22.c3 as c1, 
                (select xxxxxxxx from students3)
                   as c2, 
                ref_22.c2 as c3, 
                ref_22.c0 as c4
              from 
                jennifer_0 as ref_22
              where (null AND
-- 1671294892
 null) 
                and ((1<>1))) as subq_2
          on (null <>
-- 1876855542
 subq_2.c2)
        inner join students3 as ref_23
        on (ref_20.c1 = ref_23.student_id4 )
      on (ref_18.c0 is NULL)
  where (EXISTS (
      select  
          ref_23.xxxxxxxx as c0, 
          ref_15.student_id2 as c1, 
          LAST_INSERT_ID
-- 1954784284
(
            subq_2.c2) as c2, 
          ref_17.c6 as c3, 
          ref_14.c6 as c4, 
          ref_14.c1 as c5, 
          ref_15.student_id2 as c6, 
          ref_26.c0 as c7, 
          ref_15.student_id2 as c8, 
          ref_18.c2 as c9
        from 
          jennifer_1 as ref_24
            inner join students as ref_25
              inner join jennifer_3 as ref_26
              on ((1<>1))
            on (ref_23.ttt &
-- 1433925857
 ref_23.ttt)
        where ref_24.c34 &&
-- 221558440
 ref_24.c7)) 
    or (ref_23.ttt ||
-- 606199759
 subq_2.c2)
