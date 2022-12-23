WITH 
jennifer_0 AS (select  
    1 as c0, 
    (select xxxxxxxx from students3)
       as c1, 
    ref_6.student_id as c2, 
    (select student_id3 from students)
       as c3
  from 
    (select  
              (select xxxxxxxx from students3)
                 as c0, 
              ref_0.ttt as c1, 
              ref_0.xxxxxxxx as c2, 
              ref_0.xxxxxxxx as c3
            from 
              students3 as ref_0
            where ref_0.student_id4 AND
-- 44495950
 ref_0.ttt) as subq_0
        left join students3 as ref_1
        on (subq_0.c0 <
-- 256004034
 ref_1.student_id4)
      left join (select  
                ref_2.student_id as c0, 
                ref_3.xxxxxxxx as c1, 
                ref_2.student_id3 as c2, 
                ref_2.student_id2 as c3, 
                (select student_id from students)
                   as c4, 
                ref_2.student_id3 as c5, 
                ref_3.student_id4 as c6
              from 
                students as ref_2
                  inner join students3 as ref_3
                  on (ref_3.xxxxxxxx is not NULL)
              where (ref_3.xxxxxxxx is NULL) 
                or (ref_2.student_id MOD
-- 146243684
 ref_3.ttt)) as subq_1
          right join students as ref_4
            right join students3 as ref_5
            on (ref_4.student_id = ref_5.student_id4 )
          on (subq_1.c4 = ref_4.student_id )
        left join students as ref_6
        on (ref_4.student_id3 is NULL)
      on (subq_1.c1 &&
-- 1103762797
 ref_1.ttt)
  where subq_1.c2 OR
-- 954330691
 subq_0.c3), 

jennifer_1 AS (select  
    ref_15.student_id2 as c0
  from 
    students as ref_7
      inner join students3 as ref_8
        inner join students3 as ref_9
          inner join students as ref_10
                  left join students as ref_11
                  on (ref_10.student_id = ref_11.student_id )
                left join students3 as ref_12
                on (ref_10.student_id2 &
-- 376669325
 ref_12.xxxxxxxx)
              left join students as ref_13
              on (ref_13.student_id is not NULL)
            inner join students3 as ref_14
              right join students as ref_15
              on (ref_14.student_id4 &
-- 3193828
 34)
            on ((1=1))
          on (ref_12.ttt <=
-- 677013029
 ref_14.ttt)
        on ((1<>1))
      on (ref_7.student_id3 = ref_10.student_id )
  where (1=1)), 

jennifer_2 AS (select  
    ref_16.student_id as c0, 
    ref_16.student_id as c1, 
    case when EXISTS (
        select  
            ref_21.xxxxxxxx as c0, 
            subq_3.c0 as c1, 
            ref_21.xxxxxxxx as c2, 
            subq_3.c0 as c3, 
            ref_21.ttt as c4, 
            ref_16.student_id3 as c5, 
            subq_3.c0 as c6, 
            ref_16.student_id3 as c7, 
            ref_21.student_id4 as c8, 
            subq_2.c0 as c9, 
            ref_21.student_id4 as c10, 
            subq_2.c0 as c11, 
            subq_2.c0 as c12, 
            ref_16.student_id as c13, 
            ref_21.ttt as c14, 
            ref_21.xxxxxxxx as c15, 
            ref_16.student_id as c16, 
            ref_16.student_id3 as c17, 
            ref_21.ttt as c18, 
            subq_2.c0 as c19, 
            ref_16.student_id2 as c20, 
            subq_3.c0 as c21, 
            ref_16.student_id as c22, 
            subq_2.c0 as c23, 
            ref_16.student_id as c24, 
            ref_16.student_id3 as c25, 
            ref_16.student_id as c26, 
            ref_21.student_id4 as c27, 
            subq_3.c0 as c28, 
            ref_21.ttt as c29, 
            ref_21.xxxxxxxx as c30
          from 
            students3 as ref_21
          where ref_21.student_id4 <
-- 1387508863
 ref_21.ttt) then ref_16.student_id3 else ref_16.student_id3 end
       as c2, 
    subq_3.c0 as c3, 
    subq_3.c0 as c4, 
    coalesce(case when subq_2.c0 >=
-- 904402852
 subq_2.c0 then subq_2.c0 else subq_2.c0 end
        ,
      subq_2.c0) as c5, 
    subq_3.c0 as c6, 
    subq_3.c0 as c7
  from 
    students as ref_16
      inner join (select  
              ref_17.ttt as c0
            from 
              students3 as ref_17
            where ref_17.ttt is NULL) as subq_2
        right join (select  
              ref_19.student_id2 as c0
            from 
              students3 as ref_18
                inner join students as ref_19
                on (ref_19.student_id3 &
-- 734899758
 ref_18.ttt)
            where ((ref_19.student_id3 is not NULL) 
                and (((ref_18.ttt <=
-- 1362332345
 ref_18.xxxxxxxx) 
                    and (ref_19.student_id3 OR
-- 954330691
 ref_18.xxxxxxxx)) 
                  or ((ref_19.student_id3 %
-- 1934946106
 ref_19.student_id) 
                    and (ref_18.ttt /
-- 1980263431
 ref_18.ttt)))) 
              or (ref_18.ttt is not NULL)) as subq_3
        on (EXISTS (
            select  
                ref_20.student_id as c0, 
                subq_3.c0 as c1, 
                ref_20.student_id3 as c2, 
                subq_2.c0 as c3, 
                subq_2.c0 as c4, 
                subq_2.c0 as c5, 
                ref_20.student_id2 as c6, 
                ref_20.student_id as c7
              from 
                students as ref_20
              where (1<>1)))
      on ((select xxxxxxxx from students3)
             %
-- 177149193
 null)
  where coalesce(case when subq_2.c0 <
-- 2042744428
 subq_2.c0 then coalesce(VALUES
-- 799400810
(
            subq_2.c0),
          (select xxxxxxxx from students3)
            ) else coalesce(VALUES
-- 799400810
(
            subq_2.c0),
          (select xxxxxxxx from students3)
            ) end
        ,
      (select xxxxxxxx from students3)
        ) <
-- 256004034
 coalesce(ref_16.student_id3,
      subq_3.c0)), 

jennifer_3 AS (select  
    case when subq_4.c2 <=
-- 677013029
 case when (1<>1) then subq_4.c2 else subq_4.c2 end
           then subq_4.c2 else subq_4.c2 end
       as c0, 
    nullif(subq_4.c1,
      subq_4.c1) as c1
  from 
    (select  
          ref_22.xxxxxxxx as c0, 
          ref_24.student_id as c1, 
          ref_25.ttt as c2
        from 
          students3 as ref_22
                inner join students as ref_23
                on (ref_22.student_id4 = ref_23.student_id )
              inner join students as ref_24
              on ((1<>1))
            left join students3 as ref_25
            on (ref_24.student_id3 = ref_25.student_id4 )
        where null &&
-- 1217568547
 ref_22.ttt) as subq_4
  where subq_4.c2 ||
-- 620044208
 subq_4.c0)
select  
    case when (ref_28.student_id4 OR
-- 718191779
 ref_26.ttt) 
        and (ref_34.ttt <>
-- 1721446521
 ref_26.xxxxxxxx) then ref_29.ttt else ref_29.ttt end
       as c0, 
    ref_32.c0 as c1, 
    ref_33.c0 as c2, 
    ref_31.student_id as c3, 
    INSTR
-- 1391999209
(
      ref_33.c7,
      subq_5.c0) as c4, 
    ref_30.c6 as c5, 
    ref_28.ttt as c6, 
    ref_28.student_id4 as c7, 
    subq_5.c1 as c8, 
    ref_26.ttt as c9, 
    subq_5.c0 as c10, 
    case when ref_28.ttt XOR
-- 75993010
 ref_30.c5 then ref_29.xxxxxxxx else ref_29.xxxxxxxx end
       as c11, 
    ref_29.xxxxxxxx as c12, 
    ref_30.c0 as c13, 
    nullif(ref_33.c1,
      ref_31.student_id) as c14, 
    coalesce(ref_26.xxxxxxxx,
      case when ref_34.ttt ||
-- 1482606669
 40 then ref_29.xxxxxxxx else ref_29.xxxxxxxx end
        ) as c15
  from 
    students3 as ref_26
      inner join (select  
                ref_27.xxxxxxxx as c0, 
                ref_27.xxxxxxxx as c1, 
                ref_27.xxxxxxxx as c2
              from 
                students3 as ref_27
              where ref_27.student_id4 AND
-- 44495950
 ref_27.ttt) as subq_5
          inner join students3 as ref_28
          on (ref_28.ttt LIKE
-- 698498295
 subq_5.c0)
        right join students3 as ref_29
            inner join jennifer_2 as ref_30
                right join students as ref_31
                on (ref_30.c3 %
-- 1934946106
 ref_30.c1)
              inner join jennifer_1 as ref_32
              on (ref_30.c5 !=
-- 92295431
 ref_30.c5)
            on ((ref_31.student_id /
-- 1213240857
 ref_29.ttt) 
                and (ref_29.xxxxxxxx ^
-- 1510318460
 ref_32.c0))
          right join jennifer_2 as ref_33
            left join students3 as ref_34
            on (ref_34.xxxxxxxx &
-- 695630512
 ref_33.c5)
          on (ref_29.ttt = ref_33.c5 )
        on (subq_5.c0 is NULL)
      on (case when ((((select xxxxxxxx from students3)
                       MOD
-- 248573965
 ref_30.c4) 
                  and (subq_5.c1 !=
-- 1261817689
 ref_30.c5)) 
                or (((select xxxxxxxx from students3)
                       <=
-- 260583252
 ref_26.ttt) 
                  and (((1<>1)) 
                    or (69 is NULL)))) 
              and (ref_34.xxxxxxxx <>
-- 2004850422
 ref_33.c5) then ref_31.student_id2 else ref_31.student_id2 end
             is not NULL)
  where (((1<>1)) 
      or (ref_31.student_id2 is not NULL)) 
    or (ref_33.c4 <
-- 1313365118
 subq_5.c2)
