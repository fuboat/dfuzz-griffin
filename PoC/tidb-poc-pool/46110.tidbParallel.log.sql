select  
  ref_1.student_id as c0, 
  ref_2.student_id3 as c1
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id3 as c9, 
          ref_0.student_id as c10
        from 
          students as ref_0
        where ref_0.student_id2 |
-- 1518749253
 coalesce((select xxxxxxxx from students3)
              ,
            null)) as subq_0
    right join students as ref_1
        inner join students as ref_2
        on (ref_2.student_id2 ||
-- 1142577956
 null)
      right join (select  
            ref_3.ttt as c0, 
            ref_3.xxxxxxxx as c1, 
            ref_3.ttt as c2
          from 
            students3 as ref_3
          where EXISTS (
            select  
                ref_4.student_id as c0
              from 
                students as ref_4
              where ref_3.xxxxxxxx <
-- 1117830110
 (select xxxxxxxx from students3)
                  )) as subq_1
      on ((subq_1.c0 /
-- 1307347180
 subq_1.c0) 
          or (subq_1.c1 <>
-- 376544687
 ref_2.student_id3))
    on (subq_1.c0 ^
-- 1117667944
 subq_1.c2)
where VALUES
-- 64143910
(
    ref_2.student_id3) *
-- 296638053
 GREATEST
-- 841546849
(
    subq_0.c1,
    8)