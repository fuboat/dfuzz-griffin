select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  nullif(subq_0.c2,
    subq_0.c3) as c2, 
  subq_0.c0 as c3
from 
  (select  
        log
-- 1529131195
(
          ref_0.student_id3,
          ref_3.ttt) as c0, 
        ref_2.student_id as c1, 
        ref_1.student_id2 as c2, 
        ref_1.student_id3 as c3, 
        ref_2.student_id2 as c4
      from 
        students as ref_0
          left join students as ref_1
            left join students as ref_2
              right join students3 as ref_3
              on (ref_3.ttt XOR
-- 804798971
 ref_3.xxxxxxxx)
            on (ref_1.student_id3 is not NULL)
          on (ref_3.ttt MOD
-- 1669165879
 ref_3.xxxxxxxx)
      where ref_2.student_id2 is NULL) as subq_0
where VALUES
-- 1774706704
(
    subq_0.c4) &
-- 1615167308
 subq_0.c4