select  
  69 as c0
from 
  (select  
        subq_0.c3 as c0, 
        case when (EXISTS (
              select  
                  ref_1.student_id3 as c0
                from 
                  students as ref_1
                where (subq_0.c3 <
-- 838339348
 (select xxxxxxxx from students3)
                      ) 
                  or ((1<>1)))) 
            and ((1=1)) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           as c1, 
        6 as c2
      from 
        (select  
              ref_0.student_id3 as c0, 
              ref_0.student_id as c1, 
              ref_0.student_id2 as c2, 
              (select ttt from students3)
                 as c3
            from 
              students as ref_0
            where (1<>1)) as subq_0
      where (1=1)) as subq_1
where subq_1.c0 &&
-- 1294535618
 acos
-- 808704963
(
    subq_1.c0)