select  
  subq_0.c6 as c0, 
  subq_0.c4 as c1, 
  ref_0.student_id3 as c2, 
  ref_4.student_id2 as c3, 
  ref_0.student_id3 as c4, 
  ref_0.student_id3 as c5, 
  ref_0.student_id3 as c6, 
  coalesce(ref_4.student_id3,
    nullif(ref_0.student_id3,
      ref_0.student_id)) as c7, 
  ref_4.student_id3 as c8, 
  subq_0.c1 as c9, 
  case when subq_0.c0 &
-- 1433925857
 subq_0.c2 then coalesce(ref_4.student_id,
      24) else coalesce(ref_4.student_id,
      24) end
     as c10, 
  ref_4.student_id3 as c11, 
  subq_0.c7 as c12, 
  ref_0.student_id as c13, 
  ref_4.student_id as c14, 
  ref_0.student_id2 as c15, 
  (select student_id3 from students)
     as c16
from 
  students as ref_0
    right join (select  
            ref_1.ttt as c0, 
            ref_3.ttt as c1, 
            ref_2.student_id as c2, 
            ref_1.xxxxxxxx as c3, 
            ref_1.xxxxxxxx as c4, 
            ref_3.xxxxxxxx as c5, 
            ref_3.ttt as c6, 
            ref_3.student_id4 as c7
          from 
            students3 as ref_1
                inner join students as ref_2
                on (ref_1.ttt AND
-- 1280321648
 null)
              right join students3 as ref_3
              on (ref_1.xxxxxxxx MOD
-- 337453826
 ref_3.ttt)
          where (ref_1.ttt /
-- 1869470124
 ref_3.student_id4) 
            or (ref_1.student_id4 !=
-- 1025202362
 null)) as subq_0
      right join students as ref_4
      on ((1<>1))
    on (((1<>1)) 
        or (subq_0.c0 &&
-- 1469348094
 subq_0.c1))
where ref_0.student_id3 ||
-- 991810563
 VALUES
-- 59770330
(
    ref_0.student_id3)