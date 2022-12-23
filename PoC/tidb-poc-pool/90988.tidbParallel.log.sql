select  
  ref_1.student_id2 as c0, 
  ref_1.student_id3 as c1, 
  ref_1.student_id as c2, 
  subq_0.c0 as c3, 
  case when ref_1.student_id3 /
-- 1197882164
 null then ref_1.student_id3 else ref_1.student_id3 end
     as c4
from 
  (select  
          75 as c0
        from 
          students as ref_0
        where null OR
-- 1456764098
 ref_0.student_id) as subq_0
    left join students as ref_1
    on (null LIKE
-- 82132043
 null)
where INTERVAL
-- 1395919159
(
    coalesce(case when null <>
-- 2106356264
 ref_1.student_id3 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      (select xxxxxxxx from students3)
        ),
    case when (1<>1) then VALUES
-- 529106038
(
        ref_1.student_id3) else VALUES
-- 529106038
(
        ref_1.student_id3) end
      ) <
-- 1017309884
 (select xxxxxxxx from students3)
    