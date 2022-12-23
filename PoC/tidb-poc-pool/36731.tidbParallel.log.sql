WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          ref_0.student_id3 as c0
        from 
          students as ref_0
        where ref_0.student_id is not NULL) as subq_0
  where case when EXISTS (
        select  
            ref_1.student_id2 as c0, 
            subq_0.c0 as c1, 
            ref_1.student_id2 as c2, 
            subq_0.c0 as c3, 
            subq_0.c0 as c4
          from 
            students as ref_1
          where ref_1.student_id2 |
-- 2137798942
 null) then UNIX_TIMESTAMP
-- 163559090
(
        nullif(null,
          null)) else UNIX_TIMESTAMP
-- 163559090
(
        nullif(null,
          null)) end
       AND
-- 1556658347
 case when subq_0.c0 <
-- 52165898
 subq_0.c0 then case when (select xxxxxxxx from students3)
             /
-- 368163787
 subq_0.c0 then (select ttt from students3)
           else (select ttt from students3)
           end
         else case when (select xxxxxxxx from students3)
             /
-- 368163787
 subq_0.c0 then (select ttt from students3)
           else (select ttt from students3)
           end
         end
      ), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    ref_7.student_id4 as c1, 
    ref_7.ttt as c2, 
    ref_8.student_id3 as c3, 
    ref_8.student_id3 as c4, 
    ref_8.student_id3 as c5, 
    ref_6.student_id2 as c6, 
    ref_6.student_id as c7, 
    ref_6.student_id as c8, 
    AES_DECRYPT
-- 1718899831
(
      ref_6.student_id,
      ref_6.student_id) as c9, 
    ref_7.xxxxxxxx as c10, 
    subq_1.c3 as c11, 
    case when ((1=1)) 
        and ((select ttt from students3)
             %
-- 1802148194
 subq_1.c3) then ref_7.ttt else ref_7.ttt end
       as c12, 
    ref_7.xxxxxxxx as c13, 
    ref_8.student_id as c14, 
    ref_6.student_id2 as c15, 
    ref_6.student_id2 as c16, 
    ref_6.student_id2 as c17, 
    ref_6.student_id2 as c18, 
    ref_6.student_id2 as c19, 
    case when ((1=1)) 
        or (88 is NULL) then ref_8.student_id else ref_8.student_id end
       as c20, 
    ref_6.student_id as c21
  from 
    (select  
            ref_2.student_id as c0, 
            ref_5.student_id2 as c1, 
            ref_5.student_id3 as c2, 
            ref_4.student_id2 as c3
          from 
            students as ref_2
                right join students3 as ref_3
                on (ref_3.ttt !=
-- 1146975669
 ref_2.student_id3)
              inner join students as ref_4
                left join students as ref_5
                on (ref_4.student_id = ref_5.student_id )
              on (ref_2.student_id = ref_4.student_id )
          where ref_3.xxxxxxxx >=
-- 484784786
 ref_2.student_id3) as subq_1
      inner join students as ref_6
          inner join students3 as ref_7
          on (ref_7.ttt %
-- 374967600
 ref_7.xxxxxxxx)
        right join students as ref_8
        on (ref_6.student_id3 = ref_8.student_id )
      on (((select ttt from students3)
               MOD
-- 1062158823
 ref_7.ttt) 
          or (ref_8.student_id3 OR
-- 1440727863
 ref_7.xxxxxxxx))
  where ((case when ref_8.student_id3 !=
-- 1072616468
 ref_7.xxxxxxxx then null else null end
           >=
-- 2123100731
 ref_7.xxxxxxxx) 
      or (ref_7.xxxxxxxx is NULL)) 
    and (((1=1)) 
      or (subq_1.c0 ||
-- 1660641217
 subq_1.c1))), 

jennifer_2 AS (select  
    subq_2.c1 as c0, 
    subq_2.c3 as c1, 
    subq_2.c0 as c2
  from 
    (select  
          ref_9.student_id3 as c0, 
          (select student_id3 from students)
             as c1, 
          (select student_id4 from students3)
             as c2, 
          ref_9.student_id as c3
        from 
          students as ref_9
        where (ref_9.student_id2 MOD
-- 461669460
 ref_9.student_id) 
          and (EXISTS (
            select  
                ref_9.student_id3 as c0, 
                ref_10.student_id4 as c1
              from 
                students3 as ref_10
              where ref_10.ttt AND
-- 76912470
 ref_9.student_id3))) as subq_2
  where ((EXISTS (
        select  
            (select student_id2 from students)
               as c0, 
            ref_11.student_id2 as c1, 
            ref_11.student_id as c2, 
            (select ttt from students3)
               as c3, 
            subq_2.c3 as c4, 
            ref_11.student_id2 as c5, 
            subq_2.c1 as c6
          from 
            students as ref_11
          where null <>
-- 1284614710
 null)) 
      or (EXISTS (
        select  
            ref_12.xxxxxxxx as c0, 
            ref_12.xxxxxxxx as c1, 
            ref_12.xxxxxxxx as c2, 
            subq_2.c0 as c3, 
            ref_12.ttt as c4, 
            (select student_id2 from students)
               as c5, 
            ref_12.xxxxxxxx as c6, 
            ref_12.xxxxxxxx as c7, 
            subq_2.c1 as c8, 
            ref_12.student_id4 as c9, 
            subq_2.c2 as c10, 
            subq_2.c1 as c11, 
            subq_2.c1 as c12, 
            ref_12.student_id4 as c13, 
            subq_2.c2 as c14, 
            26 as c15, 
            subq_2.c3 as c16, 
            ref_12.ttt as c17, 
            ref_12.student_id4 as c18, 
            subq_2.c3 as c19, 
            subq_2.c0 as c20, 
            subq_2.c0 as c21, 
            subq_2.c2 as c22, 
            ref_12.student_id4 as c23, 
            subq_2.c1 as c24
          from 
            students3 as ref_12
          where ref_12.xxxxxxxx !=
-- 348132501
 subq_2.c3))) 
    and (EXISTS (
      select  
          subq_2.c0 as c0, 
          subq_2.c2 as c1, 
          ref_13.student_id2 as c2, 
          ref_13.student_id2 as c3, 
          ref_14.student_id as c4, 
          ref_15.xxxxxxxx as c5, 
          ref_15.student_id4 as c6, 
          ref_13.student_id as c7, 
          ref_15.xxxxxxxx as c8
        from 
          students as ref_13
              inner join students as ref_14
              on (ref_13.student_id3 = ref_14.student_id )
            right join students3 as ref_15
            on ((1<>1))
        where ref_13.student_id3 *
-- 957893884
 VALUES
-- 110826703
(
            ref_13.student_id3))))
select  
    case when (ref_18.c2 !=
-- 310094165
 ref_16.ttt) 
        and ((ref_19.c20 &&
-- 281844238
 subq_3.c1) 
          and ((1=1))) then subq_3.c1 else subq_3.c1 end
       as c0, 
    ref_19.c10 as c1, 
    ref_19.c14 as c2, 
    ref_16.xxxxxxxx as c3, 
    ref_17.c0 as c4, 
    ref_17.c0 as c5, 
    ref_18.c18 as c6, 
    (select student_id from students)
       as c7, 
    ref_20.student_id as c8, 
    ref_18.c17 as c9, 
    ref_19.c7 as c10
  from 
    students3 as ref_16
      inner join jennifer_0 as ref_17
            inner join jennifer_1 as ref_18
            on ((1<>1))
          inner join jennifer_1 as ref_19
            right join students as ref_20
            on (((ref_19.c3 &&
-- 673424768
 ref_19.c12) 
                  and (ref_19.c12 =
-- 1286236129
 ref_19.c21)) 
                and ((ref_19.c0 =
-- 121101940
 ref_19.c10) 
                  or ((1=1))))
          on (ref_18.c2 !=
-- 1428800553
 ref_19.c10)
        left join (select  
              ref_21.student_id3 as c0, 
              ref_21.student_id3 as c1, 
              ref_21.student_id3 as c2, 
              ref_21.student_id as c3, 
              ref_21.student_id2 as c4
            from 
              students as ref_21
            where (select xxxxxxxx from students3)
                 >
-- 1503075218
 ref_21.student_id3) as subq_3
        on (ref_19.c2 XOR
-- 436877981
 ref_18.c4)
      on (ref_16.xxxxxxxx = ref_19.c10 )
  where (ref_19.c3 LIKE
-- 330588736
 ref_18.c4) 
    or ((EXISTS (
        select  
            ref_19.c14 as c0, 
            ref_16.student_id4 as c1, 
            ref_23.c3 as c2, 
            ref_16.xxxxxxxx as c3
          from 
            students as ref_22
              inner join jennifer_1 as ref_23
              on ((ref_23.c12 *
-- 1945493634
 ref_19.c10) 
                  or (ref_18.c13 LIKE
-- 649826567
 ref_18.c13))
          where ref_16.student_id4 <=
-- 1016536753
 (select ttt from students3)
              )) 
      and ((EXISTS (
          select  
              subq_3.c3 as c0, 
              87 as c1, 
              ref_18.c17 as c2
            from 
              students as ref_24
            where ref_19.c21 is not NULL)) 
        and ((ref_16.xxxxxxxx =
-- 2126558185
 ref_18.c13) 
          or (ref_19.c11 =
-- 121101940
 ref_16.xxxxxxxx))))
