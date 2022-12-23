WITH 
jennifer_0 AS (select  
    ref_3.ttt as c0, 
    subq_0.c11 as c1, 
    ref_3.ttt as c2, 
    ref_3.xxxxxxxx as c3, 
    case when subq_0.c8 /
-- 690403859
 subq_0.c11 then coalesce(ref_5.student_id4,
        subq_0.c1) else coalesce(ref_5.student_id4,
        subq_0.c1) end
       as c4, 
    subq_0.c9 as c5
  from 
    (select  
            69 as c0, 
            ref_1.student_id as c1, 
            ref_0.student_id3 as c2, 
            ref_1.student_id2 as c3, 
            ref_0.student_id2 as c4, 
            ref_1.student_id as c5, 
            ref_0.student_id2 as c6, 
            (select student_id3 from students)
               as c7, 
            ref_1.student_id as c8, 
            ref_1.student_id as c9, 
            (select student_id3 from students)
               as c10, 
            ref_1.student_id as c11, 
            ref_1.student_id as c12
          from 
            students as ref_0
              inner join students as ref_1
              on ((1=1))
          where ((select xxxxxxxx from students3)
                 MOD
-- 230599058
 (select xxxxxxxx from students3)
                ) 
            and ((1<>1))) as subq_0
      inner join students3 as ref_2
          left join students3 as ref_3
            inner join students3 as ref_4
            on (ref_4.ttt XOR
-- 736067389
 ref_3.xxxxxxxx)
          on (ref_4.ttt &
-- 1549955102
 ref_4.ttt)
        inner join students3 as ref_5
        on (ref_2.xxxxxxxx = ref_5.xxxxxxxx )
      on ((ref_3.student_id4 ^
-- 1833639755
 subq_0.c0) 
          or (ref_5.xxxxxxxx is not NULL))
  where (subq_0.c1 OR
-- 744287207
 subq_0.c7) 
    or (ref_2.xxxxxxxx LIKE
-- 1053031425
 subq_0.c7)), 

jennifer_1 AS (select  
    ref_11.student_id4 as c0, 
    ref_13.ttt as c1, 
    ref_12.student_id4 as c2, 
    ref_12.ttt as c3, 
    subq_1.c3 as c4
  from 
    (select  
              ref_6.student_id2 as c0, 
              ref_6.student_id2 as c1, 
              ref_6.student_id3 as c2, 
              ref_6.student_id as c3, 
              ref_6.student_id3 as c4, 
              ref_6.student_id2 as c5
            from 
              students as ref_6
            where ref_6.student_id !=
-- 317377203
 null) as subq_1
        inner join students3 as ref_7
            inner join students as ref_8
                inner join students as ref_9
                on ((1<>1))
              right join students as ref_10
                inner join students3 as ref_11
                on (ref_10.student_id !=
-- 379783181
 ref_11.xxxxxxxx)
              on ((1<>1))
            on (ref_11.xxxxxxxx <=
-- 1184141656
 ref_7.xxxxxxxx)
          left join students3 as ref_12
            left join students3 as ref_13
            on (ref_13.ttt <>
-- 1351629795
 ref_13.xxxxxxxx)
          on (EXISTS (
              select  
                  ref_11.student_id4 as c0, 
                  ref_8.student_id3 as c1, 
                  ref_7.ttt as c2, 
                  ref_7.ttt as c3, 
                  ref_11.ttt as c4, 
                  ref_7.xxxxxxxx as c5, 
                  ref_10.student_id3 as c6, 
                  (select xxxxxxxx from students3)
                     as c7, 
                  56 as c8, 
                  ref_13.student_id4 as c9, 
                  (select xxxxxxxx from students3)
                     as c10, 
                  ref_11.ttt as c11, 
                  ref_9.student_id3 as c12, 
                  ref_14.student_id4 as c13, 
                  ref_11.xxxxxxxx as c14, 
                  ref_13.xxxxxxxx as c15, 
                  ref_14.xxxxxxxx as c16
                from 
                  students3 as ref_14
                where (1=1)))
        on (ref_13.xxxxxxxx MOD
-- 1526244275
 subq_1.c5)
      inner join (select  
            ref_16.ttt as c0, 
            ref_15.student_id as c1, 
            ref_16.ttt as c2, 
            ref_16.xxxxxxxx as c3, 
            ref_16.student_id4 as c4, 
            ref_16.student_id4 as c5, 
            ref_15.student_id3 as c6, 
            ref_15.student_id3 as c7, 
            ref_15.student_id3 as c8, 
            ref_16.xxxxxxxx as c9, 
            ref_15.student_id2 as c10, 
            76 as c11, 
            ref_15.student_id2 as c12, 
            ref_16.xxxxxxxx as c13
          from 
            students as ref_15
              left join students3 as ref_16
              on (null LIKE
-- 1414629910
 ref_16.ttt)
          where (1<>1)) as subq_2
      on ((1<>1))
  where case when subq_2.c13 <=
-- 1184141656
 ref_7.xxxxxxxx then ref_11.student_id4 else ref_11.student_id4 end
       /
-- 2087194340
 subq_2.c0)
select  
    JSON_EXTRACT
-- 1875300052
(
      ref_22.student_id2,
      ref_20.ttt) as c0, 
    subq_3.c0 as c1, 
    ref_19.student_id4 as c2, 
    ref_19.ttt as c3, 
    ref_21.student_id2 as c4, 
    subq_3.c2 as c5, 
    ref_21.student_id2 as c6, 
    ref_20.ttt as c7
  from 
    students3 as ref_17
        inner join jennifer_0 as ref_18
          left join students3 as ref_19
              right join students3 as ref_20
                right join students as ref_21
                on (ref_20.student_id4 = ref_21.student_id )
              on (ref_19.ttt = ref_20.ttt )
            inner join students as ref_22
            on (ref_21.student_id2 &
-- 553363473
 ref_19.xxxxxxxx)
          on (ref_22.student_id2 <>
-- 164116154
 ref_18.c3)
        on (ref_18.c2 >
-- 1483200960
 (select xxxxxxxx from students3)
              )
      left join (select  
            ref_24.student_id2 as c0, 
            ref_24.student_id3 as c1, 
            ref_23.student_id as c2
          from 
            students as ref_23
              right join students as ref_24
              on (ref_23.student_id = ref_24.student_id )
          where EXISTS (
            select  
                ref_23.student_id2 as c0, 
                ref_25.c0 as c1, 
                ref_24.student_id3 as c2
              from 
                jennifer_1 as ref_25
                  inner join students3 as ref_26
                  on (ref_23.student_id2 <=
-- 510935322
 ref_25.c1)
              where ref_24.student_id2 AND
-- 1068618951
 ref_26.xxxxxxxx)) as subq_3
      on (ref_20.xxxxxxxx LIKE
-- 1053031425
 ref_22.student_id2)
  where NULLIF
-- 1033881459
(
      coalesce(ref_18.c2,
        ref_17.ttt),
      VALUES
-- 1533653506
(
        subq_3.c1)) *
-- 1149581134
 ref_18.c3
