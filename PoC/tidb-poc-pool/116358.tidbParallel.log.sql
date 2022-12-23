select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5
from 
  (select  
        ref_0.student_id3 as c0
      from 
        students as ref_0
          right join students3 as ref_1
          on (ref_1.ttt <=
-- 87755422
 ref_0.student_id3)
      where ref_1.ttt ^
-- 2069110699
 ref_1.xxxxxxxx) as subq_0
where (log
-- 790413831
(
      case when subq_0.c0 is NULL then VALUES
-- 782630773
(
          subq_0.c0) else VALUES
-- 782630773
(
          subq_0.c0) end
        ,
      (select ttt from students3)
        ) >=
-- 1329132133
 subq_0.c0) 
  and (subq_0.c0 is NULL)