select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1
from 
  (select  
        (select ttt from students3)
           as c0, 
        ref_2.student_id4 as c1
      from 
        students3 as ref_0
            left join students as ref_1
              left join students3 as ref_2
              on (ref_2.ttt >=
-- 256640967
 ref_2.xxxxxxxx)
            on ((1=1))
          inner join students as ref_3
          on ((1=1))
      where (1=1)) as subq_0
where subq_0.c1 OR
-- 1894414408
 repeat
-- 84506719
(
    case when ((1<>1)) 
        and (subq_0.c1 !=
-- 758351644
 null) then coalesce(case when subq_0.c1 AND
-- 1714061190
 subq_0.c1 then null else null end
          ,
        (select xxxxxxxx from students3)
          ) else coalesce(case when subq_0.c1 AND
-- 1714061190
 subq_0.c1 then null else null end
          ,
        (select xxxxxxxx from students3)
          ) end
      ,
    nullif((select xxxxxxxx from students3)
        ,
      VALUES
-- 570342530
(
        subq_0.c0)))