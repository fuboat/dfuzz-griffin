select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2, 
  subq_0.c1 as c3, 
  case when (1=1) then subq_0.c1 else subq_0.c1 end
     as c4, 
  subq_0.c1 as c5, 
  subq_0.c1 as c6
from 
  (select  
        ref_1.student_id as c0, 
        ref_0.ttt as c1
      from 
        students3 as ref_0
          right join students as ref_1
          on (ref_0.student_id4 ||
-- 74552805
 ref_0.xxxxxxxx)
      where (VALUES
-- 1675439379
(
            ref_0.xxxxxxxx) /
-- 971899228
 ref_0.xxxxxxxx) 
        or (EXISTS (
          select  
              ref_0.student_id4 as c0, 
              84 as c1, 
              ref_1.student_id3 as c2, 
              ref_0.student_id4 as c3, 
              ref_2.ttt as c4, 
              ref_0.student_id4 as c5, 
              ref_0.ttt as c6
            from 
              students3 as ref_2
            where (ref_2.xxxxxxxx =
-- 1307565984
 ref_2.ttt) 
              and ((1=1))))) as subq_0
where (select ttt from students3)
     |
-- 19485054
 subq_0.c1