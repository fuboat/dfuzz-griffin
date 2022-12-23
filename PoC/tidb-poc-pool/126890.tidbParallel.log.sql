select  
  ref_1.student_id3 as c0, 
  ref_2.student_id as c1, 
  ref_2.student_id2 as c2
from 
  students3 as ref_0
    left join students as ref_1
        inner join students as ref_2
        on (ref_2.student_id is NULL)
      inner join (select  
            ref_3.student_id2 as c0, 
            ref_3.student_id as c1, 
            ref_3.student_id as c2, 
            ref_3.student_id3 as c3, 
            100 as c4, 
            ref_3.student_id as c5, 
            ref_3.student_id3 as c6, 
            ref_3.student_id2 as c7, 
            ref_3.student_id2 as c8, 
            ref_3.student_id3 as c9, 
            (select student_id4 from students3)
               as c10, 
            ref_3.student_id3 as c11, 
            ref_3.student_id2 as c12, 
            10 as c13, 
            ref_3.student_id as c14, 
            ref_3.student_id as c15, 
            ref_3.student_id as c16
          from 
            students as ref_3
          where ref_3.student_id2 &&
-- 376358898
 null) as subq_0
      on ((ref_1.student_id3 >=
-- 1571851391
 (select ttt from students3)
              ) 
          or ((select xxxxxxxx from students3)
               ||
-- 1755471652
 null))
    on (ref_0.student_id4 = ref_1.student_id )
where ((nullif(subq_0.c14,
        subq_0.c5) is NULL) 
    or (VALUES
-- 944090200
(
        ref_0.xxxxxxxx) |
-- 1518749253
 case when ref_0.xxxxxxxx MOD
-- 990608995
 ref_0.ttt then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
        )) 
  or ((ceil
-- 904732036
(
        ref_0.xxxxxxxx) ||
-- 277944539
 null) 
    or (ref_0.xxxxxxxx |
-- 1799906078
 ref_0.ttt))