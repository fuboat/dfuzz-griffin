select distinct 
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  subq_0.c2 as c2
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_2.student_id4 as c1, 
        ref_1.student_id3 as c2
      from 
        students3 as ref_0
          left join students as ref_1
            right join students3 as ref_2
            on (ref_2.xxxxxxxx >=
-- 335322394
 ref_2.student_id4)
          on (ref_0.student_id4 ||
-- 488059543
 ref_2.ttt)
      where ref_2.student_id4 is NULL) as subq_0
where (subq_0.c1 <>
-- 270683403
 subq_0.c1) 
  or (coalesce(VALUES
-- 1961205062
(
        subq_0.c2),
      subq_0.c2) ||
-- 544521668
 subq_0.c1)