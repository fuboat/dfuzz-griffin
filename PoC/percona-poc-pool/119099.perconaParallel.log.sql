select  
  (select student_id4 from students3)
     as c0
from 
  (select  
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                ref_1.xxxxxxxx as c1, 
                ref_1.xxxxxxxx as c2, 
                ref_1.xxxxxxxx as c3, 
                ref_1.student_id4 as c4, 
                77 as c5
              from 
                students3 as ref_1
              where ref_1.xxxxxxxx <
-- 150708052
 null) then 44 else 44 end
           as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2
      from 
        (select  
              (select student_id4 from students3)
                 as c0
            from 
              students as ref_0
            where (select xxxxxxxx from students3)
                 &
-- 1094773668
 (select xxxxxxxx from students3)
                ) as subq_0
      where (1<>1)) as subq_1
where (null >=
-- 1638904314
 least
-- 2047242782
(
      null,
      null)) 
  and (nullif((select xxxxxxxx from students3)
        ,
      coalesce((select xxxxxxxx from students3)
          ,
        case when (select xxxxxxxx from students3)
               <>
-- 1240377420
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          )) <
-- 1157396247
 subq_1.c2)