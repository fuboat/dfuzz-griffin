select  
  ref_0.xxxxxxxx as c0, 
  ref_0.ttt as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  subq_1.c0 as c4, 
  ref_0.xxxxxxxx as c5, 
  subq_1.c0 as c6, 
  subq_1.c0 as c7, 
  subq_1.c0 as c8, 
  nullif(42,
    ref_0.student_id4) as c9
from 
  students3 as ref_0
    right join (select  
          subq_0.c2 as c0
        from 
          (select  
                ref_1.ttt as c0, 
                ref_1.student_id4 as c1, 
                ref_1.xxxxxxxx as c2
              from 
                students3 as ref_1
              where ref_1.ttt <=
-- 745425661
 ref_1.student_id4) as subq_0
        where subq_0.c0 ||
-- 2143124030
 subq_0.c2) as subq_1
    on ((1<>1))
where ref_0.ttt &
-- 1548233367
 VALUES
-- 103827878
(
    ref_0.ttt)