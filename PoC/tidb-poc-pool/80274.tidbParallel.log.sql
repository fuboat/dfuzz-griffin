WITH 
jennifer_0 AS (select  
    ref_0.student_id4 as c0, 
    ref_0.ttt as c1, 
    ref_0.ttt as c2
  from 
    students3 as ref_0
  where ref_0.student_id4 >=
-- 1119129706
 ref_0.student_id4)
select  
    coalesce(ref_8.student_id3,
      ref_8.student_id2) as c0, 
    ref_5.c0 as c1
  from 
    students3 as ref_1
          right join jennifer_0 as ref_2
            inner join students as ref_3
            on (ref_2.c1 OR
-- 1956246677
 ref_3.student_id2)
          on ((select xxxxxxxx from students3)
                 >=
-- 752027138
 ref_1.xxxxxxxx)
        inner join students3 as ref_4
          inner join jennifer_0 as ref_5
          on (ref_5.c0 ^
-- 1148917313
 ref_5.c0)
        on (ref_2.c1 = ref_4.ttt )
      right join students as ref_6
              left join students3 as ref_7
              on (ref_6.student_id2 = ref_7.student_id4 )
            right join students as ref_8
            on (ref_8.student_id3 is NULL)
          left join (select  
                ref_9.c1 as c0, 
                ref_9.c0 as c1, 
                ref_9.c0 as c2
              from 
                jennifer_0 as ref_9
              where ((1=1)) 
                or (null XOR
-- 129851426
 ref_9.c0)) as subq_0
          on (ref_7.ttt ||
-- 189577091
 ref_7.xxxxxxxx)
        right join jennifer_0 as ref_10
          right join jennifer_0 as ref_11
            left join students3 as ref_12
            on (ref_12.student_id4 is NULL)
          on (ref_10.c2 =
-- 393352512
 ref_12.xxxxxxxx)
        on (subq_0.c2 = ref_11.c0 )
      on (ref_12.xxxxxxxx >=
-- 752027138
 ref_4.xxxxxxxx)
  where (VALUES
-- 1003852790
(
        ref_1.xxxxxxxx) AND
-- 527271028
 ref_4.xxxxxxxx) 
    or (ref_7.xxxxxxxx *
-- 506059129
 ref_12.xxxxxxxx)
