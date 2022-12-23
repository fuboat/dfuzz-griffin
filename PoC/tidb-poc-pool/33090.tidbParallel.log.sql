select  
  subq_1.c1 as c0, 
  subq_1.c0 as c1, 
  subq_0.c1 as c2, 
  nullif(ref_1.xxxxxxxx,
    subq_0.c2) as c3, 
  ref_1.ttt as c4
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.student_id4 as c3, 
          ref_0.ttt as c4, 
          ref_0.xxxxxxxx as c5
        from 
          students3 as ref_0
        where ref_0.ttt <
-- 1342709943
 ref_0.ttt) as subq_0
    right join students3 as ref_1
      left join (select  
            88 as c0, 
            ref_2.student_id3 as c1, 
            ref_2.student_id3 as c2
          from 
            students as ref_2
          where null AND
-- 904402852
 (select student_id4 from students3)
              ) as subq_1
      on ((ref_1.ttt |
-- 1948641364
 ref_1.ttt) 
          and (subq_1.c1 OR
-- 146243684
 subq_1.c2))
    on (subq_0.c1 OR
-- 248573965
 subq_0.c5)
where subq_0.c4 <
-- 1342709943
 VALUES
-- 1407875045
(
    ref_1.ttt)