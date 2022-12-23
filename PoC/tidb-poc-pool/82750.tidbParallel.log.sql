select  
  (select ttt from students3)
     as c0, 
  subq_0.c6 as c1, 
  case when subq_0.c2 |
-- 1707746139
 (select student_id4 from students3)
         then (select ttt from students3)
       else (select ttt from students3)
       end
     as c2
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id3 as c1, 
        ref_1.student_id4 as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_0.student_id3 as c4, 
        (select xxxxxxxx from students3)
           as c5, 
        ref_0.student_id3 as c6, 
        ref_1.ttt as c7, 
        ref_1.xxxxxxxx as c8
      from 
        students as ref_0
          left join students3 as ref_1
          on (ref_1.xxxxxxxx &
-- 1469348094
 ref_1.xxxxxxxx)
      where VALUES
-- 298662559
(
          ref_1.ttt) >
-- 570073850
 ref_1.xxxxxxxx) as subq_0
where (select student_id3 from students)
     is NULL