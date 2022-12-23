select  
  subq_0.c0 as c0, 
  (select student_id3 from students)
     as c1, 
  subq_0.c1 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  (select xxxxxxxx from students3)
     as c5
from 
  (select  
        ref_2.ttt as c0, 
        ref_1.student_id2 as c1
      from 
        students as ref_0
            right join students as ref_1
            on (((ref_1.student_id2 is not NULL) 
                  or (ref_0.student_id3 is NULL)) 
                or (((select xxxxxxxx from students3)
                       LIKE
-- 2012422292
 null) 
                  and (ref_1.student_id =
-- 1469703419
 null)))
          inner join students3 as ref_2
          on ((1=1))
      where (select student_id2 from students)
           is NULL) as subq_0
where (nullif(null,
      null) <>
-- 197629923
 subq_0.c0) 
  or ((case when (select xxxxxxxx from students3)
             !=
-- 1730888980
 subq_0.c0 then VALUES
-- 323791664
(
          subq_0.c0) else VALUES
-- 323791664
(
          subq_0.c0) end
         >
-- 560130791
 subq_0.c1) 
    or ((select xxxxxxxx from students3)
         *
-- 1108400044
 subq_0.c1))