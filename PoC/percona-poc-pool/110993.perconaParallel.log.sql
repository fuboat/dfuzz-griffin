select  
  subq_1.c3 as c0, 
  subq_1.c4 as c1
from 
  (select  
        subq_0.c2 as c0, 
        subq_0.c0 as c1, 
        case when EXISTS (
            select  
                subq_0.c1 as c0, 
                ref_1.ttt as c1
              from 
                students3 as ref_1
              where subq_0.c1 |
-- 1448421160
 subq_0.c1) then 3 else 3 end
           as c2, 
        subq_0.c0 as c3, 
        subq_0.c2 as c4
      from 
        (select  
              ref_0.student_id4 as c0, 
              (select student_id from students)
                 as c1, 
              ref_0.student_id4 as c2
            from 
              students3 as ref_0
            where ref_0.ttt <=
-- 1791656812
 ref_0.ttt) as subq_0
      where case when (select xxxxxxxx from students3)
               ||
-- 1725536167
 (select ttt from students3)
               then subq_0.c1 else subq_0.c1 end
           ||
-- 994078901
 null) as subq_1
where null ||
-- 383260151
 subq_1.c4