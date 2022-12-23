select  
  subq_1.c0 as c0, 
  subq_1.c3 as c1
from 
  (select  
        (select xxxxxxxx from students3)
           as c0, 
        subq_0.c4 as c1, 
        subq_0.c3 as c2, 
        subq_0.c0 as c3, 
        case when EXISTS (
            select  
                subq_0.c2 as c0, 
                45 as c1, 
                subq_0.c2 as c2
              from 
                students3 as ref_1
              where (1<>1)) then (select ttt from students3)
             else (select ttt from students3)
             end
           as c4, 
        subq_0.c5 as c5, 
        subq_0.c5 as c6, 
        subq_0.c2 as c7, 
        subq_0.c1 as c8, 
        subq_0.c3 as c9, 
        subq_0.c5 as c10, 
        subq_0.c1 as c11
      from 
        (select  
              ref_0.student_id4 as c0, 
              ref_0.ttt as c1, 
              (select student_id4 from students3)
                 as c2, 
              29 as c3, 
              (select ttt from students3)
                 as c4, 
              ref_0.student_id4 as c5, 
              ref_0.student_id4 as c6
            from 
              students3 as ref_0
            where 93 is NULL) as subq_0
      where nullif((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) /
-- 1151328709
 (select student_id from students)
          ) as subq_1
where subq_1.c0 =
-- 893790039
 subq_1.c7