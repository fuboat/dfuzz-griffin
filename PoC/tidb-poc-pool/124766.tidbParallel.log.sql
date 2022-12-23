select  
  subq_0.c1 as c0, 
  subq_0.c3 as c1, 
  subq_0.c8 as c2, 
  52 as c3
from 
  (select  
        (select student_id3 from students)
           as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_0.student_id2 as c3, 
        ref_1.student_id4 as c4, 
        ref_1.ttt as c5, 
        ref_1.xxxxxxxx as c6, 
        coalesce(ref_1.student_id4,
          ref_0.student_id) as c7, 
        ref_1.student_id4 as c8, 
        ref_1.xxxxxxxx as c9, 
        ref_1.xxxxxxxx as c10, 
        ref_1.ttt as c11, 
        ref_1.xxxxxxxx as c12, 
        ref_1.ttt as c13, 
        ref_1.student_id4 as c14, 
        VALUES
-- 1261227241
(
          ref_1.ttt) as c15
      from 
        students as ref_0
          left join students3 as ref_1
          on (ref_1.xxxxxxxx ||
-- 1738110294
 (select ttt from students3)
                )
      where (ref_0.student_id !=
-- 1365180540
 ref_0.student_id2) 
        or (ref_1.ttt &
-- 1477171087
 ref_1.xxxxxxxx)) as subq_0
where ((subq_0.c15 |
-- 272020127
 subq_0.c15) 
    or (nullif(subq_0.c11,
        subq_0.c5) MOD
-- 1941690360
 subq_0.c11)) 
  or (subq_0.c12 LIKE
-- 1402961682
 subq_0.c4)