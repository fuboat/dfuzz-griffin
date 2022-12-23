select  
  43 as c0
from 
  (select  
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                subq_0.c0 as c1, 
                75 as c2, 
                100 as c3, 
                subq_0.c0 as c4, 
                subq_0.c0 as c5, 
                subq_0.c0 as c6, 
                ref_1.student_id as c7, 
                ref_1.student_id as c8
              from 
                students as ref_1
              where ref_1.student_id2 is NULL) then 4 else 4 end
           as c0, 
        (select xxxxxxxx from students3)
           as c1, 
        71 as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        subq_0.c0 as c5, 
        subq_0.c0 as c6, 
        subq_0.c0 as c7, 
        subq_0.c0 as c8, 
        (select student_id from students)
           as c9
      from 
        (select  
              (select student_id4 from students3)
                 as c0
            from 
              students3 as ref_0
            where (select student_id4 from students3)
                 *
-- 1022953428
 ref_0.xxxxxxxx) as subq_0
      where ST_Distance
-- 1842144953
(
          subq_0.c0,
          (select xxxxxxxx from students3)
            ) <
-- 894321892
 nullif(case when subq_0.c0 is NULL then (select ttt from students3)
               else (select ttt from students3)
               end
            ,
          case when (1<>1) then (select ttt from students3)
               else (select ttt from students3)
               end
            )) as subq_1
where subq_1.c7 is not NULL