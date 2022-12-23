select  
  ref_1.ttt as c0, 
  subq_0.c0 as c1, 
  ref_1.ttt as c2
from 
  (select  
            ref_0.ttt as c0, 
            ref_0.ttt as c1, 
            ref_0.student_id4 as c2, 
            ref_0.student_id4 as c3
          from 
            students3 as ref_0
          where ref_0.student_id4 AND
-- 1690665464
 ref_0.xxxxxxxx) as subq_0
      left join students3 as ref_1
      on (subq_0.c2 ^
-- 1789908814
 subq_0.c1)
    right join (select  
          ref_2.xxxxxxxx as c0, 
          ref_2.xxxxxxxx as c1, 
          ref_2.student_id4 as c2, 
          ref_2.ttt as c3, 
          ref_3.ttt as c4, 
          ref_2.xxxxxxxx as c5
        from 
          students3 as ref_2
            left join students3 as ref_3
            on ((1=1))
        where ref_2.ttt /
-- 2087134089
 ref_2.student_id4) as subq_1
    on ((ref_1.student_id4 XOR
-- 748066247
 subq_0.c1) 
        or ((1<>1)))
where greatest
-- 1504008687
(
    subq_1.c1,
    VALUES
-- 411640411
(
      subq_1.c1)) is NULL