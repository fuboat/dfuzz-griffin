select  
  subq_1.c7 as c0, 
  nullif(subq_1.c1,
    subq_1.c9) as c1, 
  ref_2.student_id2 as c2, 
  subq_1.c4 as c3
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.xxxxxxxx as c1
        from 
          students3 as ref_0
        where ref_0.student_id4 |
-- 272020127
 ref_0.student_id4) as subq_0
    left join (select  
            ref_1.ttt as c0, 
            (select student_id from students)
               as c1, 
            ref_1.ttt as c2, 
            71 as c3, 
            ref_1.ttt as c4, 
            ref_1.student_id4 as c5, 
            ref_1.xxxxxxxx as c6, 
            ref_1.ttt as c7, 
            ref_1.xxxxxxxx as c8, 
            ref_1.student_id4 as c9, 
            ref_1.ttt as c10, 
            ref_1.xxxxxxxx as c11
          from 
            students3 as ref_1
          where (ref_1.student_id4 %
-- 412776091
 ref_1.student_id4) 
            and ((ref_1.student_id4 ||
-- 1941727088
 ref_1.xxxxxxxx) 
              and (ref_1.xxxxxxxx <
-- 1450573622
 null))) as subq_1
      inner join students as ref_2
      on (subq_1.c3 = ref_2.student_id )
    on (subq_1.c4 *
-- 200747796
 subq_0.c1)
where subq_1.c6 /
-- 1351797369
 VALUES
-- 1424415507
(
    ref_2.student_id2)