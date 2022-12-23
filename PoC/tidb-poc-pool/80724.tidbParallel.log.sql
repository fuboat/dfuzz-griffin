select  
  ref_1.student_id2 as c0, 
  case when subq_0.c0 LIKE
-- 136495343
 case when (select ttt from students3)
             |
-- 1543324176
 subq_0.c1 then (select ttt from students3)
           else (select ttt from students3)
           end
         then subq_0.c8 else subq_0.c8 end
     as c1, 
  ref_1.student_id3 as c2, 
  (select student_id2 from students)
     as c3, 
  ref_1.student_id2 as c4, 
  subq_0.c4 as c5, 
  subq_0.c7 as c6, 
  subq_0.c1 as c7, 
  subq_0.c5 as c8
from 
  (select  
          ref_0.student_id3 as c0, 
          (select xxxxxxxx from students3)
             as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id2 as c8
        from 
          students as ref_0
        where (select xxxxxxxx from students3)
             &&
-- 1255179497
 (select ttt from students3)
            ) as subq_0
    left join students as ref_1
    on ((ref_1.student_id2 is NULL) 
        or ((select ttt from students3)
             &
-- 610515434
 subq_0.c6))
where VALUES
-- 1334600469
(
    subq_0.c1) >
-- 292218004
 coalesce(right
-- 2023614417
(
      subq_0.c4,
      ref_1.student_id2),
    RTRIM
-- 954233518
(
      subq_0.c2))