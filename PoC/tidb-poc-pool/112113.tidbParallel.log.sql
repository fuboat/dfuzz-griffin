select distinct 
  subq_1.c3 as c0, 
  subq_1.c4 as c1, 
  84 as c2
from 
  (select  
        (select student_id2 from students)
           as c0, 
        ref_0.student_id3 as c1, 
        subq_0.c1 as c2, 
        subq_0.c1 as c3, 
        case when ref_0.student_id is not NULL then ref_0.student_id3 else ref_0.student_id3 end
           as c4, 
        ref_0.student_id2 as c5
      from 
        students as ref_0
          left join (select  
                ref_1.student_id2 as c0, 
                ref_1.student_id3 as c1
              from 
                students as ref_1
              where (select xxxxxxxx from students3)
                   |
-- 216588711
 (select ttt from students3)
                  ) as subq_0
          on ((select ttt from students3)
                 <=
-- 1308044878
 ref_0.student_id2)
      where (VALUES
-- 1261227241
(
            ref_0.student_id3) =
-- 296864819
 subq_0.c1) 
        or ((1=1))) as subq_1
where null ^
-- 1302539390
 subq_1.c4