select  
  coalesce(subq_0.c0,
    SUBTIME
-- 1967905751
(
      subq_0.c0,
      null)) as c0, 
  subq_0.c0 as c1, 
  case when case when (((select xxxxxxxx from students3)
                 *
-- 155324914
 subq_0.c0) 
            or (subq_0.c0 is not NULL)) 
          and (null !=
-- 1957747793
 (select student_id from students)
              ) then null else null end
         /
-- 971899228
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
     as c2
from 
  (select  
        ref_1.student_id2 as c0
      from 
        students as ref_0
          left join students as ref_1
          on (ref_1.student_id =
-- 719346228
 null)
      where VALUES
-- 2070199088
(
          ref_0.student_id3) |
-- 262692685
 ref_1.student_id) as subq_0
where (subq_0.c0 is not NULL) 
  or (subq_0.c0 is NULL)