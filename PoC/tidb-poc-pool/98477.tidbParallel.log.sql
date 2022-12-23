select  
  subq_0.c0 as c0, 
  case when subq_0.c0 >=
-- 1654017501
 (select ttt from students3)
         then subq_0.c0 else subq_0.c0 end
     as c1, 
  subq_0.c0 as c2
from 
  (select  
        ref_0.student_id2 as c0
      from 
        students as ref_0
          right join students as ref_1
          on ((1<>1))
      where (select xxxxxxxx from students3)
           XOR
-- 991156615
 ref_1.student_id2) as subq_0
where TIME_FORMAT
-- 1996953964
(
    VALUES
-- 734727551
(
      subq_0.c0),
    65) /
-- 1780391104
 subq_0.c0