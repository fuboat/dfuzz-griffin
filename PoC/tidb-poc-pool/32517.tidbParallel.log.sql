select  
  PERIOD_DIFF
-- 433039960
(
    subq_0.c0,
    coalesce(subq_0.c6,
      subq_0.c4)) as c0
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        ref_2.ttt as c1, 
        ref_3.xxxxxxxx as c2, 
        BIN_TO_UUID
-- 541781887
(
          ref_2.ttt,
          ref_4.student_id2) as c3, 
        ref_2.student_id4 as c4, 
        ref_2.student_id4 as c5, 
        ref_1.student_id2 as c6
      from 
        students3 as ref_0
          inner join students as ref_1
              right join students3 as ref_2
                inner join students3 as ref_3
                on (((1<>1)) 
                    or (ref_3.student_id4 MOD
-- 815859315
 ref_2.ttt))
              on (ref_3.xxxxxxxx <
-- 1117830110
 ref_3.xxxxxxxx)
            left join students as ref_4
            on ((select xxxxxxxx from students3)
                   MOD
-- 1336573917
 ref_2.xxxxxxxx)
          on (ref_2.student_id4 /
-- 1490865220
 ref_1.student_id2)
      where ref_2.ttt &&
-- 1941754140
 ref_0.xxxxxxxx) as subq_0
where (((subq_0.c3 ||
-- 189577091
 subq_0.c5) 
      or ((subq_0.c6 &
-- 526055435
 subq_0.c1) 
        or (subq_0.c4 MOD
-- 1772054180
 subq_0.c3))) 
    or (VALUES
-- 1472745083
(
        subq_0.c1) <=
-- 1485039129
 subq_0.c4)) 
  and (null >=
-- 1870912643
 subq_0.c0)