select  
  (select student_id4 from students3)
     as c0
from 
  (select  
        ref_2.xxxxxxxx as c0, 
        case when (ref_1.ttt is not NULL) 
            and (ref_2.xxxxxxxx >=
-- 1983690368
 ref_3.xxxxxxxx) then ref_2.student_id4 else ref_2.student_id4 end
           as c1, 
        ref_1.student_id4 as c2
      from 
        students as ref_0
              inner join students3 as ref_1
              on (ref_0.student_id3 ||
-- 1747844822
 ref_1.student_id4)
            inner join students3 as ref_2
            on (ref_2.xxxxxxxx ||
-- 733327814
 ref_0.student_id3)
          inner join students3 as ref_3
            right join students3 as ref_4
            on (ref_4.xxxxxxxx ||
-- 1502781486
 ref_4.ttt)
          on (ref_2.xxxxxxxx ^
-- 40610537
 ref_4.xxxxxxxx)
      where ref_3.ttt <
-- 706043324
 LEFT
-- 286983804
(
          ref_2.ttt,
          VALUES
-- 782630773
(
            ref_2.xxxxxxxx))) as subq_0
where JSON_REMOVE
-- 1815320763
(
    null,
    (select ttt from students3)
      ) &
-- 1548233367
 subq_0.c2