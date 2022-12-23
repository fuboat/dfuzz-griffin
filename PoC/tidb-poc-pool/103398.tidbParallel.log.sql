WITH 
jennifer_0 AS (select  
    case when ref_7.ttt MOD
-- 1326254146
 ref_7.xxxxxxxx then ref_3.student_id2 else ref_3.student_id2 end
       as c0, 
    ref_6.student_id as c1, 
    case when ref_2.xxxxxxxx &&
-- 1860923474
 ref_5.student_id then case when ((ref_5.student_id is not NULL) 
            and (null /
-- 914576914
 ref_2.ttt)) 
          and (EXISTS (
            select  
                ref_9.student_id4 as c0, 
                ref_11.student_id3 as c1, 
                ref_2.student_id4 as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_2.ttt as c4, 
                ref_5.student_id3 as c5, 
                ref_9.xxxxxxxx as c6
              from 
                students as ref_11
              where ref_6.student_id is not NULL)) then ref_8.ttt else ref_8.ttt end
         else case when ((ref_5.student_id is not NULL) 
            and (null /
-- 914576914
 ref_2.ttt)) 
          and (EXISTS (
            select  
                ref_9.student_id4 as c0, 
                ref_11.student_id3 as c1, 
                ref_2.student_id4 as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_2.ttt as c4, 
                ref_5.student_id3 as c5, 
                ref_9.xxxxxxxx as c6
              from 
                students as ref_11
              where ref_6.student_id is not NULL)) then ref_8.ttt else ref_8.ttt end
         end
       as c2, 
    ref_7.student_id4 as c3
  from 
    students3 as ref_0
      inner join students3 as ref_1
              inner join students3 as ref_2
              on (ref_2.ttt /
-- 1108400044
 ref_1.ttt)
            inner join students as ref_3
            on (ref_1.ttt is not NULL)
          right join students as ref_4
          on (ref_2.xxxxxxxx =
-- 1182002039
 ref_1.ttt)
        right join students as ref_5
            inner join students as ref_6
              right join students3 as ref_7
              on ((1<>1))
            on (ref_5.student_id2 >
-- 1832237385
 ref_5.student_id)
          left join students3 as ref_8
              inner join students3 as ref_9
              on ((ref_9.xxxxxxxx OR
-- 90403228
 ref_8.xxxxxxxx) 
                  or ((ref_9.xxxxxxxx LIKE
-- 1543173172
 ref_9.xxxxxxxx) 
                    and (ref_8.xxxxxxxx %
-- 384810947
 (select xxxxxxxx from students3)
                        )))
            inner join students3 as ref_10
            on (ref_10.xxxxxxxx OR
-- 1765097602
 ref_10.student_id4)
          on (ref_10.xxxxxxxx /
-- 546500941
 ref_7.xxxxxxxx)
        on (ref_3.student_id = ref_6.student_id )
      on (ref_9.ttt <=
-- 240263333
 ref_2.xxxxxxxx)
  where EXISTS (
    select  
        case when (((1<>1)) 
              or (ref_7.student_id4 !=
-- 388568830
 ref_8.xxxxxxxx)) 
            and ((ref_12.student_id4 MOD
-- 652055793
 ref_9.xxxxxxxx) 
              and (ref_10.xxxxxxxx =
-- 2058375451
 ref_7.xxxxxxxx)) then ref_10.student_id4 else ref_10.student_id4 end
           as c0, 
        ref_7.ttt as c1, 
        ref_13.student_id as c2, 
        (select ttt from students3)
           as c3, 
        (select xxxxxxxx from students3)
           as c4, 
        ref_5.student_id3 as c5, 
        ref_1.student_id4 as c6, 
        ref_12.xxxxxxxx as c7
      from 
        students3 as ref_12
          right join students as ref_13
          on (((1=1)) 
              and ((((1<>1)) 
                  or ((ref_8.xxxxxxxx /
-- 506059129
 ref_7.student_id4) 
                    or (ref_12.student_id4 is NULL))) 
                or (((1=1)) 
                  and ((1=1)))))
      where ref_2.xxxxxxxx >
-- 459860081
 ref_10.ttt)), 

jennifer_1 AS (select distinct 
    subq_0.c4 as c0, 
    ref_19.student_id4 as c1, 
    ref_17.student_id2 as c2, 
    5 as c3, 
    ref_19.student_id4 as c4
  from 
    students3 as ref_14
          right join students as ref_15
            inner join students3 as ref_16
            on (ref_15.student_id = ref_16.student_id4 )
          on (ref_14.ttt &&
-- 720770326
 ref_15.student_id2)
        inner join students as ref_17
          inner join students3 as ref_18
              inner join students3 as ref_19
              on (ref_18.ttt <>
-- 1651945308
 ref_19.student_id4)
            inner join students as ref_20
              right join students as ref_21
              on (ref_20.student_id2 <>
-- 1798003979
 ref_21.student_id3)
            on (null <=
-- 1230886687
 ref_21.student_id)
          on ((ref_21.student_id is not NULL) 
              or ((ref_17.student_id3 &
-- 140921664
 ref_21.student_id2) 
                or ((1<>1))))
        on (ref_15.student_id3 = ref_18.student_id4 )
      inner join (select  
            ref_22.student_id2 as c0, 
            ref_23.student_id4 as c1, 
            ref_24.student_id2 as c2, 
            ref_23.student_id4 as c3, 
            ref_23.xxxxxxxx as c4, 
            ref_22.student_id as c5, 
            ref_23.xxxxxxxx as c6, 
            (select xxxxxxxx from students3)
               as c7, 
            ref_22.student_id3 as c8
          from 
            students as ref_22
              left join students3 as ref_23
                right join students as ref_24
                on (ref_23.ttt <=
-- 1308330959
 null)
              on (ref_22.student_id2 = ref_23.student_id4 )
          where (EXISTS (
              select  
                  ref_23.xxxxxxxx as c0, 
                  ref_25.student_id as c1, 
                  ref_24.student_id3 as c2
                from 
                  students as ref_25
                where (ref_24.student_id3 is not NULL) 
                  and (EXISTS (
                    select  
                        ref_23.xxxxxxxx as c0, 
                        ref_23.xxxxxxxx as c1, 
                        ref_26.student_id as c2, 
                        ref_24.student_id2 as c3, 
                        ref_23.xxxxxxxx as c4, 
                        (select student_id4 from students3)
                           as c5, 
                        ref_25.student_id2 as c6, 
                        ref_23.student_id4 as c7, 
                        ref_24.student_id as c8, 
                        ref_23.xxxxxxxx as c9, 
                        ref_25.student_id2 as c10, 
                        14 as c11, 
                        ref_23.xxxxxxxx as c12, 
                        (select student_id3 from students)
                           as c13, 
                        ref_25.student_id3 as c14, 
                        ref_24.student_id3 as c15, 
                        ref_23.student_id4 as c16, 
                        ref_23.student_id4 as c17, 
                        (select student_id4 from students3)
                           as c18, 
                        ref_23.student_id4 as c19, 
                        ref_24.student_id2 as c20, 
                        ref_26.student_id3 as c21, 
                        ref_24.student_id3 as c22
                      from 
                        students as ref_26
                      where ref_22.student_id is NULL)))) 
            and ((1=1))) as subq_0
      on (39 is not NULL)
  where ref_14.xxxxxxxx MOD
-- 1420169790
 ref_14.ttt), 

jennifer_2 AS (select  
    VALUES
-- 1499833713
(
      ref_30.student_id2) as c0, 
    subq_1.c1 as c1, 
    ref_30.student_id as c2, 
    ref_31.student_id4 as c3
  from 
    (select  
            ref_29.ttt as c0, 
            ref_28.student_id2 as c1
          from 
            students as ref_27
              inner join students as ref_28
                inner join students3 as ref_29
                on (21 is not NULL)
              on (null <=
-- 899412819
 ref_29.ttt)
          where ref_29.ttt %
-- 1730888980
 ref_27.student_id2) as subq_1
      left join students as ref_30
        inner join students3 as ref_31
        on ((1=1))
      on ((ref_30.student_id |
-- 1007378125
 ref_31.xxxxxxxx) 
          and ((select student_id from students)
               <=
-- 354092234
 ref_31.xxxxxxxx))
  where ref_31.xxxxxxxx is NULL), 

jennifer_3 AS (select  
    subq_2.c8 as c0
  from 
    students as ref_32
          inner join students3 as ref_33
          on (ref_33.ttt >
-- 1799419879
 ref_33.xxxxxxxx)
        right join students as ref_34
        on ((1=1))
      left join (select  
            ref_35.xxxxxxxx as c0, 
            ref_35.ttt as c1, 
            ref_35.ttt as c2, 
            (select xxxxxxxx from students3)
               as c3, 
            ref_35.xxxxxxxx as c4, 
            82 as c5, 
            ref_35.student_id4 as c6, 
            ref_35.ttt as c7, 
            ref_35.student_id4 as c8, 
            ref_35.ttt as c9, 
            44 as c10, 
            ref_35.ttt as c11
          from 
            students3 as ref_35
          where (ref_35.student_id4 is not NULL) 
            and (((ref_35.xxxxxxxx ||
-- 708956831
 ref_35.student_id4) 
                and ((EXISTS (
                    select  
                        ref_36.student_id2 as c0, 
                        ref_35.ttt as c1, 
                        49 as c2, 
                        ref_36.student_id as c3, 
                        ref_36.student_id as c4, 
                        ref_35.student_id4 as c5, 
                        ref_35.xxxxxxxx as c6, 
                        ref_36.student_id2 as c7, 
                        ref_35.xxxxxxxx as c8
                      from 
                        students as ref_36
                      where null >=
-- 953483303
 ref_35.ttt)) 
                  or (EXISTS (
                    select  
                        ref_37.xxxxxxxx as c0, 
                        ref_37.student_id4 as c1, 
                        ref_35.ttt as c2, 
                        ref_37.xxxxxxxx as c3, 
                        ref_37.student_id4 as c4, 
                        ref_35.xxxxxxxx as c5, 
                        ref_37.student_id4 as c6, 
                        ref_37.ttt as c7, 
                        ref_35.ttt as c8, 
                        ref_35.student_id4 as c9, 
                        ref_37.student_id4 as c10, 
                        ref_35.ttt as c11
                      from 
                        students3 as ref_37
                      where ref_35.xxxxxxxx <=
-- 899412819
 ref_35.ttt)))) 
              and (ref_35.xxxxxxxx %
-- 321244823
 ref_35.ttt))) as subq_2
      on (subq_2.c11 <
-- 2002144529
 ref_32.student_id2)
  where subq_2.c3 *
-- 1769130908
 subq_2.c1)
select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1, 
    subq_3.c0 as c2, 
    subq_3.c0 as c3, 
    subq_3.c0 as c4, 
    subq_3.c0 as c5, 
    MOD
-- 1221379704
(
      ATAN2
-- 2123465261
(
        (select xxxxxxxx from students3)
          ,
        subq_3.c0),
      subq_3.c0) as c6
  from 
    (select  
          ref_38.c2 as c0
        from 
          jennifer_0 as ref_38
        where nullif(ref_38.c0,
            (select student_id from students)
              ) *
-- 2033279397
 (select xxxxxxxx from students3)
            ) as subq_3
  where EXISTS (
    select  
        subq_3.c0 as c0, 
        subq_3.c0 as c1, 
        subq_3.c0 as c2
      from 
        jennifer_2 as ref_39
          inner join students as ref_40
          on (ref_39.c3 LIKE
-- 1543891187
 6)
      where (case when ((select xxxxxxxx from students3)
                   <>
-- 2026816104
 ref_39.c1) 
              or (ref_39.c2 AND
-- 1661625565
 null) then null else null end
             !=
-- 1813284967
 ref_39.c0) 
        and ((select xxxxxxxx from students3)
             ||
-- 760207767
 ref_39.c0))
