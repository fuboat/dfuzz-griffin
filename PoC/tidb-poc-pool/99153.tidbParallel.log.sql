WITH 
jennifer_0 AS (select  
    ref_1.student_id2 as c0
  from 
    students3 as ref_0
      left join students as ref_1
      on (ref_0.xxxxxxxx >
-- 737874330
 ref_0.ttt)
  where ref_0.xxxxxxxx >
-- 1803703534
 ref_0.xxxxxxxx), 

jennifer_1 AS (select  
    subq_0.c1 as c0, 
    21 as c1, 
    subq_0.c0 as c2, 
    subq_0.c1 as c3, 
    subq_0.c1 as c4, 
    subq_0.c0 as c5, 
    subq_0.c1 as c6, 
    subq_0.c0 as c7, 
    subq_0.c1 as c8, 
    subq_0.c0 as c9, 
    subq_0.c0 as c10, 
    subq_0.c0 as c11, 
    subq_0.c1 as c12, 
    subq_0.c1 as c13, 
    subq_0.c0 as c14, 
    subq_0.c0 as c15
  from 
    (select  
          ref_2.student_id4 as c0, 
          38 as c1
        from 
          students3 as ref_2
        where ref_2.ttt MOD
-- 643212957
 null) as subq_0
  where case when subq_0.c1 is not NULL then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       <>
-- 867769063
 coalesce(case when subq_0.c0 LIKE
-- 1166377433
 (select xxxxxxxx from students3)
             then subq_0.c1 else subq_0.c1 end
        ,
      10)), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    99 as c1
  from 
    (select  
          ref_6.student_id as c0
        from 
          students3 as ref_3
              inner join students3 as ref_4
              on ((1<>1))
            right join students3 as ref_5
              right join students as ref_6
              on (ref_5.xxxxxxxx LIKE
-- 263281188
 ref_5.ttt)
            on (EXISTS (
                select  
                    44 as c0, 
                    50 as c1, 
                    ref_3.xxxxxxxx as c2
                  from 
                    students3 as ref_7
                  where (1=1)))
        where (((ref_4.ttt is NULL) 
              or (EXISTS (
                select  
                    ref_5.xxxxxxxx as c0, 
                    ref_5.ttt as c1, 
                    ref_6.student_id2 as c2
                  from 
                    students as ref_8
                  where ((ref_6.student_id is not NULL) 
                      or (((1=1)) 
                        and (ref_3.ttt >=
-- 1345815918
 ref_4.student_id4))) 
                    or (ref_5.xxxxxxxx &&
-- 487986777
 ref_4.ttt)))) 
            or (EXISTS (
              select  
                  ref_3.ttt as c0
                from 
                  students as ref_9
                where (1=1)))) 
          or (ref_4.student_id4 is NULL)) as subq_1
  where (case when ((select ttt from students3)
               *
-- 1240156349
 subq_1.c0) 
          or (subq_1.c0 is not NULL) then subq_1.c0 else subq_1.c0 end
         %
-- 360140678
 UUID_TO_BIN
-- 799400810
(
        null)) 
    and (subq_1.c0 is NULL)), 

jennifer_3 AS (select  
    ref_14.student_id2 as c0, 
    ref_11.ttt as c1, 
    ref_12.student_id2 as c2, 
    subq_2.c4 as c3
  from 
    students as ref_10
            inner join students3 as ref_11
            on (ref_11.xxxxxxxx !=
-- 2110518776
 ref_11.xxxxxxxx)
          inner join students as ref_12
            inner join students3 as ref_13
            on (ref_12.student_id = ref_13.student_id4 )
          on (ref_10.student_id3 = ref_13.student_id4 )
        inner join students as ref_14
        on (ref_12.student_id2 XOR
-- 1992301602
 ref_11.xxxxxxxx)
      inner join (select  
            ref_15.student_id as c0, 
            ref_15.student_id3 as c1, 
            (select student_id3 from students)
               as c2, 
            ref_15.student_id2 as c3, 
            (select student_id2 from students)
               as c4
          from 
            students as ref_15
          where (select xxxxxxxx from students3)
               AND
-- 2012444768
 ref_15.student_id3) as subq_2
      on (ref_12.student_id = subq_2.c0 )
  where ref_12.student_id2 >=
-- 536432691
 case when (1<>1) then subq_2.c1 else subq_2.c1 end
      ), 

jennifer_4 AS (select  
    ref_16.student_id4 as c0, 
    ref_16.ttt as c1, 
    31 as c2, 
    coalesce(ref_16.xxxxxxxx,
      ref_16.xxxxxxxx) as c3, 
    ref_16.xxxxxxxx as c4
  from 
    students3 as ref_16
  where (((select ttt from students3)
           ^
-- 323537084
 65) 
      and ((ref_16.ttt MOD
-- 643212957
 ref_16.ttt) 
        and (ref_16.ttt is NULL))) 
    or (ref_16.ttt XOR
-- 356529569
 coalesce(greatest
-- 672804793
(
          ref_16.xxxxxxxx,
          ref_16.xxxxxxxx),
        ref_16.xxxxxxxx)))
select  
    case when (ref_19.c1 |
-- 1270820277
 ref_29.c2) 
        or (ref_31.c3 =
-- 1770086200
 ref_19.c3) then 77 else 77 end
       as c0
  from 
    jennifer_0 as ref_17
        inner join jennifer_0 as ref_18
              left join jennifer_4 as ref_19
              on (ref_18.c0 = ref_19.c0 )
            left join jennifer_2 as ref_20
                right join students as ref_21
                on (((select ttt from students3)
                         OR
-- 1720065891
 (select xxxxxxxx from students3)
                        ) 
                    or (((select xxxxxxxx from students3)
                           &
-- 970339393
 null) 
                      or ((select student_id from students)
                           is not NULL)))
              left join jennifer_3 as ref_22
                  inner join students3 as ref_23
                  on ((1=1))
                left join students as ref_24
                on (ref_23.xxxxxxxx |
-- 1295059017
 ref_22.c3)
              on (ref_24.student_id is NULL)
            on (ref_23.ttt MOD
-- 1531673052
 ref_23.xxxxxxxx)
          right join jennifer_0 as ref_25
          on (ref_23.student_id4 is NULL)
        on (ref_23.ttt MOD
-- 643212957
 ref_23.ttt)
      inner join jennifer_0 as ref_26
            inner join students as ref_27
                  right join students as ref_28
                  on ((null LIKE
-- 660231636
 (select xxxxxxxx from students3)
                          ) 
                      or ((select ttt from students3)
                           ||
-- 1580138223
 ref_27.student_id2))
                right join jennifer_4 as ref_29
                on (ref_27.student_id2 = ref_29.c0 )
              inner join jennifer_2 as ref_30
              on (ref_29.c1 %
-- 1147527678
 ref_29.c3)
            on (ref_29.c1 >=
-- 127011757
 ref_29.c1)
          left join jennifer_1 as ref_31
          on (ref_31.c1 >=
-- 1178328378
 ref_29.c1)
        left join jennifer_0 as ref_32
        on ((ref_31.c2 MOD
-- 772232728
 ref_29.c4) 
            or (ref_29.c1 !=
-- 1887372903
 ref_31.c14))
      on (ref_26.c0 is not NULL)
  where coalesce(ref_19.c1,
      (select ttt from students3)
        ) MOD
-- 1651972386
 VALUES
-- 503644409
(
      ref_29.c3)
