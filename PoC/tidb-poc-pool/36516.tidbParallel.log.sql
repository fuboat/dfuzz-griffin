select  
  subq_0.c2 as c0, 
  subq_0.c1 as c1
from 
  students3 as ref_0
    left join (select  
          ref_2.xxxxxxxx as c0, 
          ref_2.xxxxxxxx as c1, 
          ref_2.ttt as c2
        from 
          students as ref_1
              left join students3 as ref_2
              on (ref_2.xxxxxxxx LIKE
-- 719824015
 ref_2.ttt)
            left join students as ref_3
            on (ref_2.ttt %
-- 1675498940
 ref_1.student_id3)
        where ref_1.student_id2 !=
-- 376291125
 ref_2.xxxxxxxx) as subq_0
    on ((ref_0.xxxxxxxx AND
-- 1057256109
 subq_0.c1) 
        and (ref_0.xxxxxxxx OR
-- 1722900352
 subq_0.c1))
where subq_0.c0 !=
-- 299872531
 POW
-- 555680018
(
    VALUES
-- 1882417411
(
      ref_0.ttt),
    PERIOD_ADD
-- 1686250819
(
      subq_0.c2,
      ref_0.student_id4))