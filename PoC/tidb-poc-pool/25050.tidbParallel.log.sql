select  
  ref_0.student_id3 as c0, 
  ref_0.student_id3 as c1, 
  ref_0.student_id as c2, 
  subq_1.c0 as c3
from 
  students as ref_0
    right join (select  
          subq_0.c0 as c0
        from 
          (select  
                ref_1.ttt as c0, 
                ref_1.student_id4 as c1, 
                ref_1.student_id4 as c2, 
                71 as c3, 
                ref_1.student_id4 as c4
              from 
                students3 as ref_1
              where (ref_1.ttt &&
-- 603570492
 ref_1.student_id4) 
                or (ref_1.xxxxxxxx ^
-- 427355115
 ref_1.student_id4)) as subq_0
        where (1<>1)) as subq_1
    on (subq_1.c0 MOD
-- 1433102829
 subq_1.c0)
where ((select xxxxxxxx from students3)
       XOR
-- 1584710873
 subq_1.c0) 
  or ((ref_0.student_id2 >
-- 1371499336
 ref_0.student_id2) 
    and ((select student_id4 from students3)
         /
-- 1350573793
 case when null ||
-- 2143124030
 VALUES
-- 218640587
(
            ref_0.student_id2) then null else null end
        ))