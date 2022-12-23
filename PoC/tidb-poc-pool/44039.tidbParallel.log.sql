select  
  ref_1.student_id2 as c0, 
  ref_0.xxxxxxxx as c1
from 
  students3 as ref_0
      right join students as ref_1
      on (ref_1.student_id2 AND
-- 1415505363
 ref_1.student_id)
    inner join (select  
          ref_2.student_id3 as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id2 as c2, 
          ref_2.student_id2 as c3, 
          ref_2.student_id2 as c4, 
          ref_2.student_id2 as c5, 
          ref_2.student_id3 as c6
        from 
          students as ref_2
        where ref_2.student_id2 &&
-- 485560280
 null) as subq_0
    on (ref_0.ttt /
-- 1186452551
 VALUES
-- 425380177
(
          ref_0.xxxxxxxx))
where ref_0.ttt &&
-- 1892066601
 subq_0.c5