select  
  ref_2.student_id3 as c0, 
  subq_0.c0 as c1, 
  ref_0.student_id as c2
from 
  students as ref_0
        inner join students3 as ref_1
        on (ref_1.ttt is NULL)
      left join students as ref_2
      on (ref_1.ttt <=
-- 1977648522
 ref_1.xxxxxxxx)
    right join (select  
          ref_3.xxxxxxxx as c0
        from 
          students3 as ref_3
        where ref_3.xxxxxxxx >=
-- 1750003033
 ref_3.xxxxxxxx) as subq_0
    on (ref_1.xxxxxxxx = subq_0.c0 )
where subq_0.c0 <
-- 889023311
 POWER
-- 1807444981
(
    ref_1.xxxxxxxx,
    VALUES
-- 30817357
(
      ref_1.xxxxxxxx))