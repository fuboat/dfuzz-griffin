select  
  ref_2.student_id2 as c0, 
  ref_0.xxxxxxxx as c1, 
  ref_0.ttt as c2
from 
  students3 as ref_0
    left join students as ref_1
          left join students as ref_2
          on ((select xxxxxxxx from students3)
                 =
-- 1635905385
 (select xxxxxxxx from students3)
                )
        inner join students3 as ref_3
        on ((ref_1.student_id3 ||
-- 431530126
 ref_1.student_id) 
            or (ref_3.ttt <
-- 159259470
 ref_1.student_id))
      inner join (select  
            ref_4.xxxxxxxx as c0, 
            ref_4.student_id4 as c1, 
            ref_4.ttt as c2, 
            ref_4.student_id4 as c3, 
            ref_4.xxxxxxxx as c4, 
            ref_4.ttt as c5, 
            ref_4.ttt as c6, 
            ref_4.student_id4 as c7, 
            ref_4.xxxxxxxx as c8, 
            ref_4.ttt as c9, 
            ref_4.ttt as c10, 
            ref_4.student_id4 as c11, 
            ref_4.xxxxxxxx as c12, 
            27 as c13, 
            ref_4.ttt as c14, 
            ref_4.student_id4 as c15
          from 
            students3 as ref_4
          where ref_4.xxxxxxxx LIKE
-- 672655340
 ref_4.xxxxxxxx) as subq_0
      on (ref_2.student_id = subq_0.c1 )
    on (subq_0.c6 !=
-- 1804289383
 subq_0.c2)
where ref_1.student_id3 XOR
-- 1826620483
 VALUES
-- 917073764
(
    subq_0.c2)