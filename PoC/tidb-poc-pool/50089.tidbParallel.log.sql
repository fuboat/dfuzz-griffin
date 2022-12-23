select  
  subq_0.c0 as c0, 
  subq_0.c4 as c1
from 
  (select  
        ref_0.student_id3 as c0, 
        66 as c1, 
        ref_1.student_id4 as c2, 
        (select student_id4 from students3)
           as c3, 
        ref_1.ttt as c4
      from 
        students as ref_0
          right join students3 as ref_1
          on (((1=1)) 
              or (ref_1.student_id4 is NULL))
      where (ref_1.xxxxxxxx !=
-- 1801979802
 ref_1.xxxxxxxx) 
        and (ref_1.student_id4 %
-- 1911759956
 ref_1.xxxxxxxx)) as subq_0
where case when null AND
-- 1775473788
 subq_0.c0 then subq_0.c3 else subq_0.c3 end
     ^
-- 1968217462
 case when (1<>1) then case when VALUES
-- 761267672
(
          subq_0.c3) =
-- 619054081
 (select student_id from students)
           then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       else case when VALUES
-- 761267672
(
          subq_0.c3) =
-- 619054081
 (select student_id from students)
           then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       end
    