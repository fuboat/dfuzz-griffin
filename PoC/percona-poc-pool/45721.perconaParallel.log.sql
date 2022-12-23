select  
  subq_1.c3 as c0, 
  subq_1.c1 as c1
from 
  (select  
        subq_0.c1 as c0, 
        (select xxxxxxxx from students3)
           as c1, 
        subq_0.c1 as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        case when EXISTS (
            select  
                ref_1.student_id as c0, 
                ref_1.student_id2 as c1, 
                subq_0.c2 as c2, 
                ref_1.student_id as c3, 
                ref_1.student_id as c4
              from 
                students as ref_1
              where subq_0.c2 MOD
-- 1628051949
 null) then (select ttt from students3)
             else (select ttt from students3)
             end
           as c5
      from 
        (select  
              ref_0.student_id as c0, 
              ref_0.student_id3 as c1, 
              (select ttt from students3)
                 as c2
            from 
              students as ref_0
            where (select ttt from students3)
                 >
-- 1879713628
 null) as subq_0
      where (case when subq_0.c2 <=
-- 1530699798
 subq_0.c2 then subq_0.c1 else subq_0.c1 end
             >
-- 600060836
 subq_0.c2) 
        and (null >=
-- 714824589
 (select xxxxxxxx from students3)
            )) as subq_1
where 65 is NULL