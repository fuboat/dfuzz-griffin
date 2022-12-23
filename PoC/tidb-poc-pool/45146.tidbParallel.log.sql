select  
  subq_1.c1 as c0, 
  (select student_id from students)
     as c1, 
  subq_1.c0 as c2
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        subq_0.c4 as c1, 
        (select student_id3 from students)
           as c2, 
        case when ref_0.ttt is not NULL then subq_0.c4 else subq_0.c4 end
           as c3, 
        subq_0.c1 as c4
      from 
        students3 as ref_0
          left join (select  
                ref_1.ttt as c0, 
                ref_1.ttt as c1, 
                ref_1.xxxxxxxx as c2, 
                ref_1.ttt as c3, 
                ref_1.ttt as c4
              from 
                students3 as ref_1
              where ref_1.student_id4 &
-- 360140678
 ref_1.student_id4) as subq_0
          on (ref_0.student_id4 LIKE
-- 1131915331
 ref_0.student_id4)
      where subq_0.c4 |
-- 1948641364
 VALUES
-- 1403667873
(
          subq_0.c1)) as subq_1
where subq_1.c2 |
-- 1883271621
 subq_1.c2