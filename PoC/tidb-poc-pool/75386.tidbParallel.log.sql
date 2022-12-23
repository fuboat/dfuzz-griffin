select  
  subq_0.c8 as c0, 
  subq_0.c5 as c1, 
  subq_0.c0 as c2, 
  75 as c3
from 
  (select  
        ref_1.student_id as c0, 
        ref_1.student_id as c1, 
        ref_0.student_id as c2, 
        ref_0.student_id2 as c3, 
        ref_1.student_id3 as c4, 
        ref_1.student_id2 as c5, 
        ref_0.student_id as c6, 
        (select ttt from students3)
           as c7, 
        ref_1.student_id3 as c8, 
        case when (1<>1) then ref_1.student_id3 else ref_1.student_id3 end
           as c9, 
        ref_1.student_id3 as c10
      from 
        students as ref_0
          left join students as ref_1
          on ((select ttt from students3)
                 %
-- 1059961393
 (select ttt from students3)
                )
      where (1=1)) as subq_0
where case when (subq_0.c6 OR
-- 1095966189
 VALUES
-- 540380270
(
          subq_0.c7)) 
      and ((subq_0.c7 AND
-- 1795519125
 (select xxxxxxxx from students3)
            ) 
        or (subq_0.c5 LIKE
-- 70636429
 subq_0.c6)) then subq_0.c4 else subq_0.c4 end
     >=
-- 653448036
 subq_0.c4