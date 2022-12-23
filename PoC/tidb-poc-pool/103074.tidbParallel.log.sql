select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.xxxxxxxx as c1
        from 
          students3 as ref_0
        where (select student_id3 from students)
             is not NULL) as subq_0
    left join (select  
          ref_1.student_id4 as c0, 
          ref_1.ttt as c1
        from 
          students3 as ref_1
        where ((select ttt from students3)
               >
-- 866755776
 ref_1.student_id4) 
          or (ref_1.student_id4 <
-- 125499895
 ref_1.ttt)) as subq_1
    on ((subq_0.c0 >
-- 2093655353
 subq_1.c0) 
        or (subq_1.c0 %
-- 1894568290
 subq_1.c0))
where (((subq_1.c1 >=
-- 1654017501
 subq_1.c0) 
      or (subq_0.c0 >
-- 789797141
 VALUES
-- 1961205062
(
          subq_1.c0))) 
    and ((subq_0.c0 <>
-- 1502023415
 subq_1.c1) 
      and ((1=1)))) 
  and (subq_0.c1 <=
-- 17170620
 (select student_id4 from students3)
      )