select  
  subq_0.c2 as c0, 
  (select student_id4 from students3)
     as c1, 
  subq_0.c4 as c2, 
  (select student_id4 from students3)
     as c3, 
  subq_0.c4 as c4, 
  subq_0.c1 as c5, 
  subq_0.c4 as c6, 
  subq_0.c4 as c7, 
  case when (subq_0.c0 is not NULL) 
      or ((select xxxxxxxx from students3)
           %
-- 1481163338
 nullif(subq_0.c0,
          subq_0.c0)) then case when subq_0.c0 is not NULL then subq_0.c2 else subq_0.c2 end
       else case when subq_0.c0 is not NULL then subq_0.c2 else subq_0.c2 end
       end
     as c8
from 
  (select  
        ref_0.ttt as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_1.student_id2 as c2, 
        ref_0.xxxxxxxx as c3, 
        VALUES
-- 943639044
(
          ref_0.ttt) as c4
      from 
        students3 as ref_0
          left join students as ref_1
          on (((1=1)) 
              or (ref_1.student_id2 <>
-- 2106356264
 ref_0.ttt))
      where ref_0.ttt |
-- 91431327
 ref_0.ttt) as subq_0
where subq_0.c4 ^
-- 78432299
 subq_0.c2