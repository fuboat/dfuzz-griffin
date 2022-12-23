WITH 
jennifer_0 AS (select  
    ref_1.student_id3 as c0, 
    case when (ref_4.ttt >
-- 621795933
 ref_3.student_id2) 
        or ((ref_4.ttt <>
-- 1721446521
 subq_0.c0) 
          or (subq_0.c3 <=
-- 2047802363
 subq_0.c3)) then ref_4.student_id4 else ref_4.student_id4 end
       as c1, 
    ref_2.student_id4 as c2, 
    ref_1.student_id2 as c3
  from 
    students as ref_0
            right join students as ref_1
              right join students3 as ref_2
              on (ref_1.student_id3 = ref_2.student_id4 )
            on (ref_0.student_id is not NULL)
          right join students as ref_3
            right join students3 as ref_4
            on (62 MOD
-- 932163249
 ref_4.ttt)
          on ((ref_4.ttt %
-- 527901404
 ref_1.student_id2) 
              and ((1<>1)))
        inner join students as ref_5
        on (ref_2.xxxxxxxx &&
-- 846404357
 ref_2.ttt)
      inner join (select  
            ref_6.ttt as c0, 
            ref_7.xxxxxxxx as c1, 
            ref_7.student_id4 as c2, 
            ref_6.xxxxxxxx as c3
          from 
            students3 as ref_6
                left join students3 as ref_7
                on ((select student_id from students)
                       is not NULL)
              inner join students as ref_8
              on (ref_8.student_id3 >
-- 1995038466
 null)
          where ref_6.ttt <>
-- 1721446521
 ref_7.ttt) as subq_0
      on (ref_2.student_id4 AND
-- 826804266
 ref_5.student_id2)
  where (subq_0.c1 <=
-- 2047802363
 subq_0.c1) 
    and (((EXISTS (
          select  
              ref_3.student_id2 as c0, 
              ref_4.ttt as c1, 
              ref_0.student_id2 as c2, 
              ref_1.student_id3 as c3
            from 
              students as ref_9
            where (ref_2.ttt AND
-- 1734833957
 ref_4.ttt) 
              and (subq_0.c3 <=
-- 2047802363
 ref_4.xxxxxxxx))) 
        or (null *
-- 2001252297
 subq_0.c3)) 
      and ((subq_0.c1 MOD
-- 76638047
 ref_3.student_id) 
        and (EXISTS (
          select  
              subq_0.c1 as c0, 
              ref_2.xxxxxxxx as c1, 
              ref_3.student_id2 as c2, 
              (select student_id3 from students)
                 as c3, 
              ref_1.student_id3 as c4, 
              ref_5.student_id2 as c5, 
              ref_10.xxxxxxxx as c6, 
              ref_0.student_id3 as c7, 
              (select ttt from students3)
                 as c8, 
              ref_2.xxxxxxxx as c9
            from 
              students3 as ref_10
            where null &&
-- 472112824
 ref_0.student_id3))))), 

jennifer_1 AS (select  
    ref_12.xxxxxxxx as c0, 
    subq_1.c6 as c1
  from 
    students as ref_11
        right join students3 as ref_12
            inner join students as ref_13
              right join students3 as ref_14
              on (ref_13.student_id3 /
-- 1804854228
 ref_13.student_id3)
            on (ref_14.xxxxxxxx MOD
-- 1960840507
 ref_14.ttt)
          right join (select  
                ref_15.student_id3 as c0, 
                ref_15.student_id3 as c1, 
                ref_15.student_id3 as c2, 
                ref_15.student_id2 as c3, 
                ref_15.student_id3 as c4, 
                ref_15.student_id as c5, 
                ref_15.student_id3 as c6, 
                ref_15.student_id3 as c7
              from 
                students as ref_15
              where null >=
-- 1361039674
 null) as subq_1
          on (subq_1.c5 %
-- 930369539
 subq_1.c3)
        on ((select student_id from students)
               <=
-- 1989344198
 ref_12.xxxxxxxx)
      inner join students as ref_16
      on (ref_12.xxxxxxxx ||
-- 2108082213
 ref_14.ttt)
  where 95 MOD
-- 1531673052
 MAKE_SET
-- 768400947
(
      31,
      ref_12.xxxxxxxx))
select  
    subq_2.c0 as c0, 
    subq_2.c2 as c1, 
    coalesce(ref_17.student_id3,
      ref_19.c1) as c2, 
    case when subq_2.c0 is not NULL then 71 else 71 end
       as c3
  from 
    students as ref_17
          left join jennifer_1 as ref_18
          on (ref_18.c0 ||
-- 2108082213
 null)
        right join jennifer_0 as ref_19
            inner join students as ref_20
            on (ref_19.c3 AND
-- 826804266
 ref_19.c3)
          left join students3 as ref_21
          on (ref_20.student_id3 = ref_21.student_id4 )
        on (((ref_21.ttt *
-- 948093345
 ref_18.c0) 
              or ((ref_21.ttt <>
-- 1875036381
 ref_18.c0) 
                or (ref_21.ttt >=
-- 1021995857
 ref_17.student_id3))) 
            or (ref_19.c0 <
-- 1313365118
 ref_21.ttt))
      right join (select  
            ref_22.c1 as c0, 
            ref_22.c0 as c1, 
            ref_22.c0 as c2, 
            ref_22.c0 as c3, 
            ref_22.c1 as c4
          from 
            jennifer_1 as ref_22
          where null <>
-- 1875036381
 ref_22.c0) as subq_2
      on (ref_18.c0 is NULL)
  where VALUES
-- 649364334
(
      ref_17.student_id2) /
-- 1213240857
 ref_19.c1
