select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  (select student_id2 from students)
     as c2
from 
  (select  
        ref_1.xxxxxxxx as c0
      from 
        students as ref_0
            left join students3 as ref_1
            on (ref_0.student_id <
-- 966482116
 ref_1.xxxxxxxx)
          right join students3 as ref_2
          on (ref_1.ttt is not NULL)
      where ref_2.ttt /
-- 1240156349
 ref_0.student_id) as subq_0
where subq_0.c0 <
-- 578884665
 case when (select ttt from students3)
         XOR
-- 850375125
 VALUES
-- 236387801
(
        subq_0.c0) then (select ttt from students3)
       else (select ttt from students3)
       end
    