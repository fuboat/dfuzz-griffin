select  
  ref_0.student_id as c0
from 
  students as ref_0
      right join students as ref_1
      on ((ref_1.student_id3 >=
-- 150517567
 null) 
          and (null >=
-- 255789528
 ref_0.student_id2))
    right join students as ref_2
    on ((1=1))
where (nullif(VALUES
-- 1315147408
(
        ref_2.student_id3),
      case when IS_IPV4_COMPAT
-- 1943679781
(
            null) <>
-- 1799878206
 (select xxxxxxxx from students3)
             then null else null end
        ) >
-- 213801961
 ref_1.student_id2) 
  or (ref_1.student_id is NULL)