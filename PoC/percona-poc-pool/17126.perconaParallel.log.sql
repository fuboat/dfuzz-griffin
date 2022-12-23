select  
  subq_1.c3 as c0
from 
  (select  
        subq_0.c2 as c0, 
        subq_0.c2 as c1, 
        subq_0.c1 as c2, 
        subq_0.c0 as c3, 
        subq_0.c3 as c4, 
        subq_0.c2 as c5, 
        subq_0.c4 as c6, 
        case when EXISTS (
            select  
                ref_1.student_id4 as c0, 
                ref_1.student_id4 as c1, 
                (select student_id4 from students3)
                   as c2, 
                ref_1.ttt as c3, 
                subq_0.c2 as c4, 
                ref_1.xxxxxxxx as c5, 
                ref_1.student_id4 as c6
              from 
                students3 as ref_1
              where EXISTS (
                select  
                    ref_1.xxxxxxxx as c0, 
                    ref_2.ttt as c1, 
                    subq_0.c2 as c2, 
                    subq_0.c2 as c3
                  from 
                    students3 as ref_2
                  where subq_0.c1 >
-- 1857744336
 ref_1.ttt)) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           as c7
      from 
        (select  
              ref_0.student_id3 as c0, 
              (select student_id2 from students)
                 as c1, 
              (select xxxxxxxx from students3)
                 as c2, 
              ref_0.student_id3 as c3, 
              ref_0.student_id2 as c4
            from 
              students as ref_0
            where null >
-- 1364008901
 87) as subq_0
      where case when ((1=1)) 
            or (null *
-- 272807722
 subq_0.c0) then subq_0.c3 else subq_0.c3 end
           is not NULL) as subq_1
where subq_1.c0 LIKE
-- 1496280432
 subq_1.c0