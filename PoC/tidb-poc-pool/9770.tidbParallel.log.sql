select  
  ref_1.xxxxxxxx as c0, 
  nullif(subq_0.c1,
    subq_0.c4) as c1
from 
  (select  
          (select student_id2 from students)
             as c0, 
          ref_0.student_id4 as c1, 
          ref_0.student_id4 as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.student_id4 as c4, 
          (select student_id3 from students)
             as c5, 
          ref_0.xxxxxxxx as c6, 
          ref_0.xxxxxxxx as c7
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx is NULL) as subq_0
    left join students3 as ref_1
    on (ref_1.ttt |
-- 262692685
 subq_0.c0)
where VALUES
-- 1791559189
(
    ref_1.ttt) /
-- 1784639529
 ref_1.xxxxxxxx