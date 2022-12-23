select  
  subq_0.c3 as c0, 
  subq_0.c2 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c3 as c4, 
  (select student_id2 from students)
     as c5, 
  subq_0.c3 as c6, 
  subq_0.c3 as c7, 
  subq_0.c2 as c8, 
  subq_0.c1 as c9, 
  subq_0.c2 as c10, 
  case when EXISTS (
      select  
          subq_0.c2 as c0
        from 
          students3 as ref_3
        where ref_3.ttt |
-- 1931513970
 ref_3.ttt) then subq_0.c1 else subq_0.c1 end
     as c11, 
  subq_0.c2 as c12
from 
  (select  
        nullif(ref_0.xxxxxxxx,
          ref_1.xxxxxxxx) as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_1.student_id4 as c2, 
        ref_1.student_id4 as c3
      from 
        students3 as ref_0
          right join students3 as ref_1
            right join students as ref_2
            on (ref_1.xxxxxxxx AND
-- 655858699
 ref_1.ttt)
          on (ref_0.xxxxxxxx &
-- 1984210012
 ref_0.ttt)
      where ref_0.ttt &
-- 1548233367
 ref_2.student_id2) as subq_0
where (subq_0.c1 >
-- 2118421993
 coalesce(FROM_BASE64
-- 1922018481
(
        subq_0.c0),
      VALUES
-- 662536258
(
        subq_0.c2))) 
  or (subq_0.c2 AND
-- 1192707556
 ISNULL
-- 1396028861
(
      subq_0.c3))