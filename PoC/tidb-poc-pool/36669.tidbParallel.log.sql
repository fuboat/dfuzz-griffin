select  
  11 as c0, 
  subq_0.c0 as c1
from 
  students3 as ref_0
    right join (select  
          (select student_id from students)
             as c0
        from 
          students3 as ref_1
        where ref_1.student_id4 is not NULL) as subq_0
    on (ref_0.student_id4 = subq_0.c0 )
where ref_0.student_id4 OR
-- 1146162141
 case when ref_0.xxxxxxxx LIKE
-- 307294213
 AES_ENCRYPT
-- 412406912
(
        ref_0.xxxxxxxx,
        VALUES
-- 408906622
(
          subq_0.c0)) then subq_0.c0 else subq_0.c0 end
    