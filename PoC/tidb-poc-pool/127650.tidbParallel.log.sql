select  
  (select student_id2 from students)
     as c0, 
  subq_0.c1 as c1
from 
  (select  
        ref_1.student_id4 as c0, 
        nullif(ref_1.student_id4,
          ref_0.student_id2) as c1, 
        (select student_id from students)
           as c2, 
        case when ref_0.student_id2 ^
-- 1272796157
 ref_1.ttt then ref_1.student_id4 else ref_1.student_id4 end
           as c3
      from 
        students as ref_0
          right join students3 as ref_1
          on (ref_0.student_id2 MOD
-- 2004504234
 ref_1.ttt)
      where ref_1.ttt ^
-- 1968217462
 ref_1.student_id4) as subq_0
where subq_0.c1 ||
-- 733327814
 case when (VALUES
-- 420544861
(
          subq_0.c1) >=
-- 1242608872
 coalesce((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            )) 
      and ((select ttt from students3)
           ^
-- 235745791
 (select xxxxxxxx from students3)
          ) then 82 else 82 end
    