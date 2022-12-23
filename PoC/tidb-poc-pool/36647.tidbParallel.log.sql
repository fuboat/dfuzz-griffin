WITH 
jennifer_0 AS (select  
    subq_0.c4 as c0, 
    ref_4.student_id4 as c1, 
    subq_0.c3 as c2, 
    ref_5.student_id as c3, 
    SUBTIME
-- 1644704928
(
      ref_5.student_id,
      ref_3.xxxxxxxx) as c4, 
    cot
-- 956993413
(
      subq_0.c1) as c5, 
    subq_0.c3 as c6, 
    RANDOM_BYTES
-- 1228126961
(
      ref_3.xxxxxxxx) as c7
  from 
    (select  
            ref_0.student_id4 as c0, 
            ref_0.xxxxxxxx as c1, 
            ref_0.xxxxxxxx as c2, 
            ref_0.ttt as c3, 
            ref_0.ttt as c4, 
            ref_0.ttt as c5, 
            57 as c6
          from 
            students3 as ref_0
          where ref_0.student_id4 |
-- 956265350
 ref_0.student_id4) as subq_0
      left join (select  
              ref_2.student_id3 as c0, 
              ref_2.student_id3 as c1, 
              ref_1.ttt as c2
            from 
              students3 as ref_1
                right join students as ref_2
                on (((1=1)) 
                    and ((select student_id from students)
                         /
-- 1603237856
 ref_1.ttt))
            where (ref_1.xxxxxxxx =
-- 944614558
 ref_1.xxxxxxxx) 
              or ((1=1))) as subq_1
        left join students3 as ref_3
          inner join students3 as ref_4
            inner join students as ref_5
            on ((1=1))
          on (ref_4.ttt ^
-- 138945954
 ref_4.xxxxxxxx)
        on (null &
-- 271247730
 ref_4.xxxxxxxx)
      on (subq_0.c3 <
-- 1411537093
 RAND
-- 385182641
(
            subq_1.c0))
  where ((1=1)) 
    or (ref_5.student_id3 is NULL))
select  
    subq_2.c1 as c0, 
    subq_2.c0 as c1, 
    (select student_id from students)
       as c2
  from 
    (select  
          ref_9.ttt as c0, 
          ref_6.student_id2 as c1
        from 
          students as ref_6
            inner join jennifer_0 as ref_7
              right join students as ref_8
                left join students3 as ref_9
                on (((1=1)) 
                    and ((1<>1)))
              on (ref_9.xxxxxxxx =
-- 1100976156
 ref_8.student_id)
            on ((1=1))
        where (1=1)) as subq_2
  where subq_2.c0 !=
-- 1183912047
 VALUES
-- 229229939
(
      subq_2.c1)
