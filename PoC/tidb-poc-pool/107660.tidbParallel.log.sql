select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  subq_0.c6 as c2, 
  subq_0.c6 as c3, 
  case when (NULLIF
-- 1221547451
(
          subq_0.c4,
          null) /
-- 296638053
 subq_0.c1) 
      and (subq_0.c2 is not NULL) then 41 else 41 end
     as c4, 
  subq_0.c3 as c5, 
  subq_0.c0 as c6
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_1.student_id4 as c1, 
        ref_0.student_id2 as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_0.student_id as c4, 
        coalesce(ref_0.student_id,
          VALUES
-- 1616090023
(
            ref_1.xxxxxxxx)) as c5, 
        ref_1.xxxxxxxx as c6
      from 
        students as ref_0
          left join students3 as ref_1
          on (ref_0.student_id = ref_1.student_id4 )
      where ((select xxxxxxxx from students3)
             OR
-- 1081038894
 ref_1.xxxxxxxx) 
        or (JSON_MERGE_PATCH
-- 1761614513
(
            ref_1.ttt,
            ref_0.student_id) is not NULL)) as subq_0
where null ^
-- 766531234
 coalesce(subq_0.c0,
    subq_0.c5)