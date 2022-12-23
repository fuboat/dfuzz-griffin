select  
  subq_1.c4 as c0, 
  MOD
-- 1661084821
(
    null,
    subq_1.c0) as c1, 
  nullif(subq_1.c0,
    subq_1.c0) as c2
from 
  (select  
        (select xxxxxxxx from students3)
           as c0, 
        ref_1.student_id as c1, 
        subq_0.c2 as c2, 
        subq_0.c1 as c3, 
        subq_0.c0 as c4
      from 
        (select  
                ref_0.student_id3 as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id2 as c2
              from 
                students as ref_0
              where null >
-- 452867621
 (select ttt from students3)
                  ) as subq_0
          left join students as ref_1
          on ((1=1))
      where ref_1.student_id3 *
-- 150122846
 VALUES
-- 1424415507
(
          subq_0.c1)) as subq_1
where subq_1.c0 =
-- 1414647625
 (select student_id from students)
    