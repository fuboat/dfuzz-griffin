WITH 
jennifer_0 AS (select  
    subq_1.c1 as c0, 
    subq_1.c4 as c1, 
    subq_1.c1 as c2, 
    case when (((subq_1.c3 <
-- 680466996
 subq_1.c3) 
            and (subq_1.c1 =
-- 382697713
 subq_1.c2)) 
          or (((subq_1.c0 <>
-- 260152959
 subq_1.c4) 
              and ((1=1))) 
            and (null MOD
-- 1369602726
 subq_1.c0))) 
        and ((select xxxxxxxx from students3)
             &&
-- 1572276965
 (select student_id4 from students3)
            ) then subq_1.c3 else subq_1.c3 end
       as c3, 
    subq_1.c0 as c4, 
    subq_1.c3 as c5, 
    subq_1.c1 as c6
  from 
    (select  
          case when ((null AND
-- 661761152
 (select student_id from students)
                    ) 
                or ((1=1))) 
              or (subq_0.c0 is not NULL) then subq_0.c0 else subq_0.c0 end
             as c0, 
          subq_0.c0 as c1, 
          subq_0.c0 as c2, 
          subq_0.c0 as c3, 
          20 as c4
        from 
          (select  
                ref_0.ttt as c0
              from 
                students3 as ref_0
              where ref_0.ttt &&
-- 1330573317
 null) as subq_0
        where (subq_0.c0 is not NULL) 
          or ((((subq_0.c0 *
-- 1631518149
 null) 
                or ((subq_0.c0 is NULL) 
                  and ((subq_0.c0 is not NULL) 
                    or (EXISTS (
                      select  
                          ref_1.xxxxxxxx as c0, 
                          subq_0.c0 as c1, 
                          ref_1.ttt as c2, 
                          subq_0.c0 as c3, 
                          48 as c4, 
                          subq_0.c0 as c5, 
                          ref_1.student_id4 as c6, 
                          ref_1.student_id4 as c7, 
                          (select ttt from students3)
                             as c8
                        from 
                          students3 as ref_1
                        where subq_0.c0 !=
-- 1804289383
 subq_0.c0))))) 
              and (subq_0.c0 is not NULL)) 
            and (21 <>
-- 349517445
 null))) as subq_1
  where subq_1.c4 OR
-- 241909610
 subq_1.c2), 

jennifer_1 AS (select  
    subq_2.c3 as c0, 
    POW
-- 623678685
(
      (select ttt from students3)
        ,
      case when (select xxxxxxxx from students3)
             is not NULL then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ) as c1, 
    subq_2.c1 as c2, 
    subq_2.c0 as c3, 
    subq_2.c2 as c4, 
    subq_2.c1 as c5, 
    subq_2.c1 as c6, 
    subq_2.c2 as c7, 
    subq_2.c3 as c8, 
    subq_2.c2 as c9, 
    subq_2.c2 as c10, 
    subq_2.c1 as c11, 
    nullif((select xxxxxxxx from students3)
        ,
      null) as c12, 
    acos
-- 1279176737
(
      (select xxxxxxxx from students3)
        ) as c13
  from 
    (select  
          ref_2.student_id as c0, 
          ref_2.student_id3 as c1, 
          ref_2.student_id as c2, 
          ref_2.student_id as c3
        from 
          students as ref_2
        where (select ttt from students3)
             is NULL) as subq_2
  where null XOR
-- 1584710873
 subq_2.c3)
select  
    ref_6.ttt as c0
  from 
    (select  
                ref_3.student_id3 as c0, 
                ref_3.student_id2 as c1, 
                ref_3.student_id2 as c2, 
                ref_3.student_id2 as c3, 
                ref_3.student_id as c4
              from 
                students as ref_3
              where (select xxxxxxxx from students3)
                   AND
-- 1186090428
 ref_3.student_id3) as subq_3
          right join students3 as ref_4
          on ((subq_3.c3 |
-- 2033505236
 subq_3.c4) 
              or (subq_3.c4 %
-- 137806862
 ref_4.xxxxxxxx))
        inner join students3 as ref_5
          left join students3 as ref_6
            inner join students as ref_7
            on ((select xxxxxxxx from students3)
                   >
-- 648031326
 ref_6.xxxxxxxx)
          on (ref_6.xxxxxxxx XOR
-- 1943003493
 ref_6.ttt)
        on (ref_6.xxxxxxxx |
-- 937558955
 subq_3.c0)
      left join (select  
            ref_11.xxxxxxxx as c0, 
            ref_9.c6 as c1, 
            ref_10.student_id4 as c2, 
            ref_8.student_id2 as c3, 
            ref_10.ttt as c4, 
            ref_11.xxxxxxxx as c5, 
            ref_8.student_id as c6, 
            ref_11.ttt as c7, 
            ref_9.c3 as c8, 
            ref_9.c1 as c9, 
            ref_8.student_id as c10, 
            ref_8.student_id as c11
          from 
            students as ref_8
                  inner join jennifer_0 as ref_9
                  on ((1<>1))
                right join students3 as ref_10
                on (null >
-- 1857962504
 ref_9.c1)
              inner join students3 as ref_11
              on ((ref_9.c2 |
-- 1021784812
 ref_9.c6) 
                  and (((1=1)) 
                    and (ref_11.ttt is not NULL)))
          where EXISTS (
            select  
                ref_11.xxxxxxxx as c0
              from 
                jennifer_0 as ref_12
              where ref_10.student_id4 AND
-- 1192707556
 ref_11.xxxxxxxx)) as subq_4
      on (ref_4.xxxxxxxx = subq_4.c0 )
  where VALUES
-- 2086888837
(
      ref_7.student_id2) >
-- 1682085273
 subq_4.c11
