select  
  subq_0.c6 as c0, 
  ref_4.student_id as c1, 
  ref_0.student_id4 as c2, 
  subq_0.c7 as c3, 
  subq_0.c6 as c4, 
  FIND_IN_SET
-- 597884486
(
    ref_0.ttt,
    subq_0.c14) as c5, 
  nullif(ref_0.xxxxxxxx,
    null) as c6, 
  ref_0.ttt as c7
from 
  students3 as ref_0
    inner join (select  
            ref_2.student_id2 as c0, 
            ref_2.student_id2 as c1, 
            ref_1.student_id as c2, 
            ref_1.student_id2 as c3, 
            ref_1.student_id2 as c4, 
            (select student_id4 from students3)
               as c5, 
            ref_2.student_id3 as c6, 
            ref_2.student_id2 as c7, 
            ref_1.student_id2 as c8, 
            ref_3.xxxxxxxx as c9, 
            ref_2.student_id3 as c10, 
            96 as c11, 
            ref_1.student_id as c12, 
            ref_1.student_id2 as c13, 
            ref_3.ttt as c14, 
            (select student_id4 from students3)
               as c15
          from 
            students as ref_1
              left join students as ref_2
                right join students3 as ref_3
                on (((ref_3.xxxxxxxx !=
-- 426704581
 ref_3.student_id4) 
                      and ((1<>1))) 
                    or (ref_3.ttt &&
-- 2138356941
 ref_3.xxxxxxxx))
              on (ref_3.ttt is NULL)
          where ref_3.ttt is not NULL) as subq_0
      right join students as ref_4
      on (subq_0.c9 <
-- 996029941
 null)
    on (ref_0.xxxxxxxx =
-- 1059847537
 ref_4.student_id)
where VALUES
-- 231014774
(
    subq_0.c9) %
-- 2143288218
 subq_0.c1