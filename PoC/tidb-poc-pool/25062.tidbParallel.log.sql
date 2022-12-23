select  
  (select ttt from students3)
     as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2
from 
  (select  
        case when ref_1.student_id3 is NULL then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
           as c0, 
        ref_1.student_id as c1
      from 
        students3 as ref_0
          left join students as ref_1
          on (ref_0.xxxxxxxx =
-- 573401868
 ref_0.ttt)
      where (35 is not NULL) 
        and (ref_0.ttt /
-- 1991516270
 ref_0.student_id4)) as subq_0
where subq_0.c1 >
-- 1503075218
 VALUES
-- 1549678649
(
    subq_0.c1)