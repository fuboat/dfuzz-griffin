select  
  subq_0.c2 as c0, 
  (select student_id2 from students)
     as c1, 
  subq_0.c10 as c2
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_1.ttt as c1, 
        ref_1.ttt as c2, 
        ref_1.student_id4 as c3, 
        ref_1.xxxxxxxx as c4, 
        ref_0.student_id as c5, 
        ref_0.student_id2 as c6, 
        ref_0.student_id3 as c7, 
        ref_0.student_id3 as c8, 
        ref_1.ttt as c9, 
        ref_0.student_id2 as c10, 
        ref_1.ttt as c11, 
        ref_1.student_id4 as c12
      from 
        students as ref_0
          left join students3 as ref_1
          on ((ref_1.ttt |
-- 1005555898
 ref_1.ttt) 
              or (ref_0.student_id3 >=
-- 1872469679
 ref_1.ttt))
      where ref_0.student_id2 ^
-- 2005944460
 ref_0.student_id3) as subq_0
where coalesce(VALUES
-- 1472745083
(
      subq_0.c4),
    subq_0.c6) OR
-- 1287483036
 case when subq_0.c7 !=
-- 990784207
 subq_0.c12 then subq_0.c10 else subq_0.c10 end
    