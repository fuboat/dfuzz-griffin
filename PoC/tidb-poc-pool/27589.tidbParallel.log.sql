select  
  coalesce(subq_0.c10,
    subq_0.c3) as c0, 
  least
-- 431520092
(
    case when ((subq_0.c10 AND
-- 373565109
 subq_0.c8) 
          or ((subq_0.c12 is NULL) 
            and (null ^
-- 169916240
 (select ttt from students3)
                ))) 
        and ((select ttt from students3)
             ||
-- 43768504
 (select ttt from students3)
            ) then null else null end
      ,
    null) as c1
from 
  (select  
        (select student_id4 from students3)
           as c0, 
        ref_1.student_id3 as c1, 
        ref_0.student_id2 as c2, 
        ref_0.student_id3 as c3, 
        ref_1.student_id3 as c4, 
        ref_1.student_id as c5, 
        ref_1.student_id as c6, 
        ref_1.student_id2 as c7, 
        ref_0.student_id3 as c8, 
        ref_0.student_id3 as c9, 
        ref_1.student_id2 as c10, 
        ref_0.student_id3 as c11, 
        ref_0.student_id3 as c12, 
        ref_1.student_id2 as c13, 
        ref_0.student_id3 as c14, 
        ref_0.student_id as c15
      from 
        students as ref_0
          right join students as ref_1
          on (null <
-- 2132885249
 ref_0.student_id3)
      where ref_1.student_id2 |
-- 867266229
 (select xxxxxxxx from students3)
          ) as subq_0
where VALUES
-- 1275803427
(
    subq_0.c0) <>
-- 1820456432
 case when case when (EXISTS (
            select  
                subq_0.c8 as c0, 
                ref_2.student_id as c1, 
                ref_2.student_id2 as c2, 
                ref_2.student_id3 as c3
              from 
                students as ref_2
              where null >
-- 953483303
 null)) 
          or ((select xxxxxxxx from students3)
               OR
-- 1145336947
 subq_0.c12) then null else null end
         >=
-- 1697538877
 (select xxxxxxxx from students3)
         then SHA
-- 2012240174
(
      (select xxxxxxxx from students3)
        ) else SHA
-- 2012240174
(
      (select xxxxxxxx from students3)
        ) end
    