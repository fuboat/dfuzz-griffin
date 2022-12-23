select  
  subq_0.c0 as c0, 
  subq_0.c2 as c1, 
  7 as c2
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_0.student_id4 as c1, 
        ref_0.xxxxxxxx as c2
      from 
        students3 as ref_0
          left join students3 as ref_1
            left join students3 as ref_2
            on (ref_1.xxxxxxxx &&
-- 846404357
 ref_1.student_id4)
          on ((1=1))
      where (ref_1.student_id4 ^
-- 1875775484
 ref_0.student_id4) 
        or ((1=1))) as subq_0
where subq_0.c1 >
-- 1484375282
 case when subq_0.c2 is NULL then case when VALUES
-- 142225129
(
          subq_0.c0) AND
-- 712838100
 (select ttt from students3)
           then (select ttt from students3)
         else (select ttt from students3)
         end
       else case when VALUES
-- 142225129
(
          subq_0.c0) AND
-- 712838100
 (select ttt from students3)
           then (select ttt from students3)
         else (select ttt from students3)
         end
       end
    