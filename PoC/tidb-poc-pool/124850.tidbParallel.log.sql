select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1
from 
  (select  
        (select student_id4 from students3)
           as c0, 
        ref_1.student_id as c1
      from 
        students as ref_0
          left join students as ref_1
          on (ref_0.student_id3 = ref_1.student_id )
      where ref_1.student_id3 >
-- 882160379
 VALUES
-- 146266066
(
          ref_1.student_id3)) as subq_0
where DATEDIFF
-- 1060494695
(
    case when EXISTS (
        select  
            ref_2.student_id2 as c0
          from 
            students as ref_2
          where (1=1)) then case when subq_0.c0 XOR
-- 983631233
 (select xxxxxxxx from students3)
             then null else null end
         else case when subq_0.c0 XOR
-- 983631233
 (select xxxxxxxx from students3)
             then null else null end
         end
      ,
    case when (1=1) then UNHEX
-- 1284263301
(
        subq_0.c1) else UNHEX
-- 1284263301
(
        subq_0.c1) end
      ) %
-- 137806862
 coalesce(case when subq_0.c1 is NULL then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ,
    case when (subq_0.c0 is NULL) 
        or ((1=1)) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      )