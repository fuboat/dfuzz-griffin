WITH 
jennifer_0 AS (select  
    coalesce(ref_0.student_id,
      (select student_id4 from students3)
        ) as c0, 
    ref_1.student_id3 as c1, 
    (select student_id2 from students)
       as c2, 
    ref_0.student_id as c3, 
    (select xxxxxxxx from students3)
       as c4, 
    ref_0.student_id2 as c5, 
    ref_1.student_id as c6, 
    ref_1.student_id2 as c7, 
    ref_1.student_id3 as c8
  from 
    students as ref_0
      right join students as ref_1
      on (ref_1.student_id %
-- 118447732
 null)
  where (select ttt from students3)
       XOR
-- 470460649
 (select ttt from students3)
      ), 

jennifer_1 AS (select  
    subq_0.c1 as c0, 
    subq_0.c1 as c1, 
    subq_0.c17 as c2, 
    subq_0.c9 as c3, 
    (select ttt from students3)
       as c4, 
    subq_0.c2 as c5, 
    subq_0.c17 as c6, 
    subq_0.c11 as c7, 
    subq_0.c7 as c8, 
    subq_0.c10 as c9, 
    subq_0.c5 as c10
  from 
    (select distinct 
          ref_2.student_id3 as c0, 
          ref_2.student_id2 as c1, 
          case when (1<>1) then ref_2.student_id2 else ref_2.student_id2 end
             as c2, 
          case when ((null AND
-- 1815351553
 (select ttt from students3)
                    ) 
                and (null &&
-- 204103717
 null)) 
              and ((EXISTS (
                  select  
                      ref_3.student_id2 as c0, 
                      ref_2.student_id3 as c1
                    from 
                      students as ref_3
                    where (1=1))) 
                or ((select ttt from students3)
                     /
-- 493505448
 (select xxxxxxxx from students3)
                    )) then ref_2.student_id3 else ref_2.student_id3 end
             as c3, 
          ref_2.student_id as c4, 
          ref_2.student_id3 as c5, 
          ref_2.student_id3 as c6, 
          ref_2.student_id2 as c7, 
          ref_2.student_id3 as c8, 
          ref_2.student_id3 as c9, 
          ref_2.student_id3 as c10, 
          ref_2.student_id as c11, 
          ref_2.student_id as c12, 
          ref_2.student_id2 as c13, 
          ref_2.student_id as c14, 
          ref_2.student_id as c15, 
          (select xxxxxxxx from students3)
             as c16, 
          ref_2.student_id3 as c17, 
          ref_2.student_id2 as c18, 
          (select student_id from students)
             as c19, 
          ref_2.student_id as c20, 
          ref_2.student_id as c21
        from 
          students as ref_2
        where (select student_id4 from students3)
             &&
-- 1579475393
 ref_2.student_id) as subq_0
  where (select ttt from students3)
       OR
-- 681501660
 case when (EXISTS (
          select  
              69 as c0, 
              subq_0.c9 as c1, 
              83 as c2, 
              ref_4.xxxxxxxx as c3, 
              subq_0.c18 as c4, 
              ref_4.ttt as c5, 
              ref_4.xxxxxxxx as c6, 
              ref_4.student_id4 as c7, 
              subq_0.c8 as c8, 
              subq_0.c15 as c9, 
              ref_4.ttt as c10, 
              ref_4.student_id4 as c11, 
              ref_4.ttt as c12, 
              subq_0.c13 as c13
            from 
              students3 as ref_4
            where ref_4.student_id4 is NULL)) 
        or (coalesce(null,
            (select ttt from students3)
              ) MOD
-- 892240124
 subq_0.c19) then subq_0.c16 else subq_0.c16 end
      ), 

jennifer_2 AS (select  
    ref_9.student_id2 as c0
  from 
    students as ref_5
      inner join students3 as ref_6
        inner join students3 as ref_7
          right join students as ref_8
            right join students as ref_9
            on (ref_8.student_id2 = ref_9.student_id )
          on (ref_7.ttt ||
-- 1090774611
 ref_7.xxxxxxxx)
        on (ref_6.xxxxxxxx &&
-- 573854393
 ref_8.student_id3)
      on (ref_5.student_id2 <
-- 1944209701
 ref_7.ttt)
  where EXISTS (
    select  
        ref_8.student_id3 as c0, 
        ref_7.xxxxxxxx as c1, 
        ref_14.student_id as c2, 
        ref_11.student_id2 as c3, 
        ref_8.student_id as c4, 
        ref_13.student_id as c5, 
        ref_8.student_id2 as c6, 
        ref_6.student_id4 as c7, 
        ref_9.student_id3 as c8, 
        ref_7.ttt as c9, 
        ref_5.student_id2 as c10, 
        ref_14.student_id3 as c11, 
        ref_15.ttt as c12
      from 
        students3 as ref_10
            left join students as ref_11
            on ((ref_9.student_id2 /
-- 157105860
 ref_9.student_id2) 
                or ((EXISTS (
                    select  
                        ref_8.student_id2 as c0
                      from 
                        students as ref_12
                      where (ref_10.student_id4 is NULL) 
                        and (ref_5.student_id2 is not NULL))) 
                  and (ref_5.student_id &
-- 2130350885
 ref_8.student_id3)))
          inner join students as ref_13
              inner join students as ref_14
              on (ref_7.xxxxxxxx |
-- 2075778678
 ref_6.xxxxxxxx)
            inner join students3 as ref_15
            on (ref_7.xxxxxxxx ^
-- 1609432971
 ref_6.ttt)
          on (ref_9.student_id is not NULL)
      where null <>
-- 132752878
 ref_15.xxxxxxxx)), 

jennifer_3 AS (select  
    ref_16.student_id2 as c0, 
    case when EXISTS (
        select  
            ref_20.student_id3 as c0, 
            ref_19.student_id as c1, 
            54 as c2, 
            32 as c3
          from 
            students as ref_18
                inner join students as ref_19
                on (null MOD
-- 653338564
 (select xxxxxxxx from students3)
                      )
              left join students as ref_20
              on (ref_19.student_id = ref_20.student_id )
          where (ref_16.student_id2 >=
-- 1068618951
 ref_16.student_id2) 
            and ((select xxxxxxxx from students3)
                 |
-- 1424071045
 ref_20.student_id2)) then case when subq_1.c0 is not NULL then ref_16.student_id3 else ref_16.student_id3 end
         else case when subq_1.c0 is not NULL then ref_16.student_id3 else ref_16.student_id3 end
         end
       as c1, 
    subq_1.c0 as c2
  from 
    students as ref_16
      left join (select  
            ref_17.student_id3 as c0, 
            ref_17.student_id as c1, 
            ref_17.student_id3 as c2, 
            ref_17.student_id as c3
          from 
            students as ref_17
          where (select xxxxxxxx from students3)
               &
-- 1488198049
 null) as subq_1
      on (ref_16.student_id = subq_1.c0 )
  where case when (select xxxxxxxx from students3)
           LIKE
-- 1353162969
 null then case when subq_1.c1 >=
-- 506094535
 null then JSON_REMOVE
-- 892686363
(
          AES_ENCRYPT
-- 739693399
(
            ref_16.student_id,
            (select xxxxxxxx from students3)
              ),
          ref_16.student_id3) else JSON_REMOVE
-- 892686363
(
          AES_ENCRYPT
-- 739693399
(
            ref_16.student_id,
            (select xxxxxxxx from students3)
              ),
          ref_16.student_id3) end
         else case when subq_1.c1 >=
-- 506094535
 null then JSON_REMOVE
-- 892686363
(
          AES_ENCRYPT
-- 739693399
(
            ref_16.student_id,
            (select xxxxxxxx from students3)
              ),
          ref_16.student_id3) else JSON_REMOVE
-- 892686363
(
          AES_ENCRYPT
-- 739693399
(
            ref_16.student_id,
            (select xxxxxxxx from students3)
              ),
          ref_16.student_id3) end
         end
       !=
-- 1565893966
 case when ref_16.student_id3 is NULL then (select ttt from students3)
         else (select ttt from students3)
         end
      ), 

jennifer_4 AS (select  
    ref_33.student_id2 as c0, 
    ref_33.student_id3 as c1, 
    ref_32.ttt as c2, 
    case when case when ref_30.student_id2 is not NULL then ref_25.student_id2 else ref_25.student_id2 end
           MOD
-- 2015346099
 ref_32.xxxxxxxx then ref_32.xxxxxxxx else ref_32.xxxxxxxx end
       as c3
  from 
    (select  
            ref_21.student_id4 as c0
          from 
            students3 as ref_21
                  inner join students3 as ref_22
                  on ((((1<>1)) 
                        and (ref_22.xxxxxxxx <>
-- 1348190464
 (select ttt from students3)
                            )) 
                      or ((select student_id4 from students3)
                           >
-- 2043228135
 ref_22.student_id4))
                left join students3 as ref_23
                on (ref_22.xxxxxxxx is not NULL)
              right join students3 as ref_24
              on (ref_22.xxxxxxxx <
-- 1455881141
 ref_21.student_id4)
          where ((1=1)) 
            or (null <
-- 639021370
 ref_21.ttt)) as subq_2
      left join students as ref_25
            inner join students3 as ref_26
              inner join students as ref_27
              on (ref_26.xxxxxxxx >
-- 1258128816
 ref_26.ttt)
            on (null *
-- 701314692
 ref_26.ttt)
          inner join students3 as ref_28
              right join students3 as ref_29
                right join students as ref_30
                on (ref_29.student_id4 = ref_30.student_id )
              on ((ref_29.xxxxxxxx <>
-- 132752878
 ref_29.xxxxxxxx) 
                  or ((ref_30.student_id2 <=
-- 1459918886
 ref_30.student_id) 
                    and (ref_28.xxxxxxxx <>
-- 1348190464
 ref_28.ttt)))
            inner join students as ref_31
              inner join students3 as ref_32
              on ((1<>1))
            on (ref_28.xxxxxxxx = ref_32.xxxxxxxx )
          on (ref_30.student_id2 is not NULL)
        right join students as ref_33
        on ((1<>1))
      on (ref_27.student_id is not NULL)
  where ref_29.ttt AND
-- 1815351553
 ref_32.ttt)
select  
    ref_43.student_id2 as c0, 
    ref_39.c2 as c1, 
    ref_42.c2 as c2, 
    ref_39.c2 as c3, 
    ref_43.student_id3 as c4, 
    subq_3.c2 as c5
  from 
    (select  
            ref_34.student_id4 as c0, 
            (select student_id from students)
               as c1, 
            ref_35.c2 as c2, 
            ref_37.c0 as c3
          from 
            students3 as ref_34
                inner join jennifer_3 as ref_35
                on (EXISTS (
                    select  
                        ref_35.c1 as c0, 
                        53 as c1, 
                        (select ttt from students3)
                           as c2, 
                        ref_36.student_id4 as c3
                      from 
                        students3 as ref_36
                      where (1<>1)))
              inner join jennifer_2 as ref_37
              on (ref_34.ttt *
-- 1150559739
 ref_34.ttt)
          where ref_34.xxxxxxxx *
-- 2069664446
 ref_34.xxxxxxxx) as subq_3
      inner join students as ref_38
              inner join jennifer_4 as ref_39
              on (ref_38.student_id = ref_39.c0 )
            inner join students as ref_40
            on (ref_39.c2 |
-- 1720746506
 ref_38.student_id3)
          left join students as ref_41
          on (ref_39.c2 MOD
-- 892240124
 ref_39.c0)
        right join jennifer_1 as ref_42
          left join students as ref_43
          on ((1<>1))
        on (ref_39.c0 = ref_42.c0 )
      on (ref_42.c4 /
-- 272807722
 VALUES
-- 1979405934
(
            ref_39.c1))
  where ((1=1)) 
    and (ref_39.c3 &&
-- 204103717
 ref_39.c3)
