WITH 
jennifer_0 AS (select  
    ref_1.ttt as c0
  from 
    (select  
              ref_0.student_id as c0, 
              ref_0.student_id as c1, 
              ref_0.student_id as c2, 
              ref_0.student_id as c3, 
              ref_0.student_id3 as c4, 
              ref_0.student_id as c5
            from 
              students as ref_0
            where ref_0.student_id2 is NULL) as subq_0
        inner join students3 as ref_1
          inner join students as ref_2
              inner join students as ref_3
              on ((select xxxxxxxx from students3)
                     <
-- 1236572484
 (select ttt from students3)
                    )
            inner join students as ref_4
            on (EXISTS (
                select  
                    ref_5.student_id as c0, 
                    ref_5.student_id as c1, 
                    ref_3.student_id as c2, 
                    ref_2.student_id3 as c3, 
                    ref_3.student_id as c4, 
                    ref_4.student_id as c5, 
                    73 as c6, 
                    ref_5.student_id2 as c7, 
                    ref_2.student_id as c8, 
                    ref_4.student_id3 as c9, 
                    7 as c10, 
                    ref_2.student_id2 as c11, 
                    ref_3.student_id2 as c12, 
                    ref_4.student_id3 as c13, 
                    ref_2.student_id3 as c14, 
                    ref_5.student_id3 as c15, 
                    ref_2.student_id as c16, 
                    ref_4.student_id as c17
                  from 
                    students as ref_5
                  where EXISTS (
                    select  
                        ref_4.student_id2 as c0, 
                        ref_5.student_id3 as c1, 
                        ref_4.student_id2 as c2, 
                        ref_5.student_id2 as c3, 
                        ref_3.student_id as c4
                      from 
                        students3 as ref_6
                      where ref_6.xxxxxxxx &&
-- 690719285
 null)))
          on (ref_1.student_id4 = ref_3.student_id )
        on ((ref_4.student_id3 AND
-- 2105739665
 ref_3.student_id3) 
            and ((select xxxxxxxx from students3)
                 *
-- 2019000513
 ref_1.xxxxxxxx))
      left join (select  
              ref_7.ttt as c0, 
              ref_7.student_id4 as c1, 
              ref_7.student_id4 as c2, 
              ref_7.student_id4 as c3, 
              ref_7.student_id4 as c4, 
              ref_7.xxxxxxxx as c5, 
              ref_7.ttt as c6, 
              ref_7.ttt as c7, 
              ref_7.student_id4 as c8, 
              ref_7.xxxxxxxx as c9, 
              ref_7.student_id4 as c10
            from 
              students3 as ref_7
            where (ref_7.ttt *
-- 308005492
 ref_7.ttt) 
              and (EXISTS (
                select  
                    ref_7.ttt as c0, 
                    ref_8.student_id as c1
                  from 
                    students as ref_8
                  where (1=1)))) as subq_1
        left join (select  
              ref_9.student_id3 as c0, 
              ref_9.student_id as c1, 
              ref_9.student_id as c2
            from 
              students as ref_9
            where (select ttt from students3)
                 %
-- 1308633691
 null) as subq_2
        on (subq_1.c10 /
-- 127465302
 subq_1.c6)
      on (((subq_1.c6 ^
-- 1691424345
 subq_1.c7) 
            and (subq_1.c1 |
-- 87440883
 ref_4.student_id2)) 
          or (subq_1.c6 >
-- 1148540304
 ref_4.student_id3))
  where ref_1.ttt >
-- 680312161
 subq_1.c6), 

jennifer_1 AS (select  
    ref_12.student_id4 as c0, 
    ref_12.xxxxxxxx as c1, 
    VALUES
-- 1406003894
(
      ref_12.ttt) as c2, 
    20 as c3, 
    ref_11.student_id2 as c4, 
    subq_3.c0 as c5, 
    ref_12.student_id4 as c6, 
    ref_11.student_id3 as c7, 
    ref_12.student_id4 as c8, 
    subq_3.c0 as c9, 
    ref_11.student_id2 as c10, 
    coalesce(ref_12.xxxxxxxx,
      subq_3.c0) as c11, 
    subq_3.c1 as c12
  from 
    (select  
            ref_10.xxxxxxxx as c0, 
            ref_10.student_id4 as c1
          from 
            students3 as ref_10
          where ref_10.student_id4 %
-- 1903428976
 ref_10.xxxxxxxx) as subq_3
      right join students as ref_11
        inner join students3 as ref_12
        on ((ref_11.student_id is not NULL) 
            and (((1=1)) 
              or (ref_12.student_id4 is not NULL)))
      on (ref_12.xxxxxxxx is not NULL)
  where (select student_id from students)
       >
-- 1042433014
 ref_12.ttt), 

jennifer_2 AS (select  
    nullif(ref_13.student_id4,
      13) as c0, 
    ref_13.xxxxxxxx as c1
  from 
    students3 as ref_13
  where ref_13.student_id4 is not NULL), 

jennifer_3 AS (select  
    case when subq_4.c4 *
-- 1953195361
 subq_4.c16 then subq_4.c2 else subq_4.c2 end
       as c0, 
    subq_4.c15 as c1, 
    (select student_id from students)
       as c2
  from 
    (select  
          ref_15.student_id2 as c0, 
          ref_15.student_id3 as c1, 
          ref_16.student_id4 as c2, 
          ref_16.xxxxxxxx as c3, 
          ref_16.xxxxxxxx as c4, 
          ref_15.student_id2 as c5, 
          ref_17.xxxxxxxx as c6, 
          ref_14.student_id3 as c7, 
          ref_15.student_id2 as c8, 
          ref_14.student_id2 as c9, 
          ref_17.ttt as c10, 
          ref_17.xxxxxxxx as c11, 
          ref_14.student_id2 as c12, 
          ref_17.ttt as c13, 
          (select student_id2 from students)
             as c14, 
          ref_15.student_id3 as c15, 
          ref_16.ttt as c16, 
          case when (select ttt from students3)
                 &&
-- 1258869009
 ref_17.xxxxxxxx then ref_16.ttt else ref_16.ttt end
             as c17
        from 
          students as ref_14
              inner join students as ref_15
              on (null |
-- 1606016843
 (select ttt from students3)
                    )
            left join students3 as ref_16
              inner join students3 as ref_17
                right join students3 as ref_18
                on (ref_18.student_id4 |
-- 1821442763
 ref_18.ttt)
              on (ref_16.student_id4 OR
-- 207934105
 ref_17.xxxxxxxx)
            on (ref_14.student_id2 = ref_16.student_id4 )
        where ref_18.xxxxxxxx ^
-- 590419697
 ref_18.ttt) as subq_4
  where subq_4.c10 is NULL)
select  
    ref_22.student_id as c0, 
    ref_22.student_id as c1, 
    ref_23.c0 as c2, 
    ref_23.c0 as c3, 
    concat_ws
-- 1216802394
(
      REPEAT
-- 617394087
(
        (select student_id from students)
          ,
        ref_19.c1),
      ref_19.c0) as c4, 
    (select student_id3 from students)
       as c5, 
    ref_23.c0 as c6, 
    (select student_id2 from students)
       as c7, 
    65 as c8, 
    ref_20.student_id2 as c9, 
    ref_23.c0 as c10
  from 
    jennifer_2 as ref_19
      inner join students as ref_20
          inner join jennifer_0 as ref_21
          on (((1=1)) 
              or ((1<>1)))
        inner join students as ref_22
            inner join jennifer_0 as ref_23
            on (ref_23.c0 is not NULL)
          left join jennifer_1 as ref_24
          on ((ref_24.c9 =
-- 1590058277
 ref_23.c0) 
              and ((ref_24.c4 &&
-- 688140074
 ref_24.c2) 
                and (ref_24.c2 MOD
-- 1451599830
 ref_24.c9)))
        on (ref_24.c11 =
-- 2132683493
 ref_24.c9)
      on (((ref_24.c0 OR
-- 941699784
 ref_22.student_id3) 
            and (ref_24.c3 =
-- 2109128336
 ref_20.student_id2)) 
          and (ref_24.c3 is not NULL))
  where ref_19.c1 XOR
-- 592112651
 case when ref_21.c0 is not NULL then ref_22.student_id3 else ref_22.student_id3 end
      
