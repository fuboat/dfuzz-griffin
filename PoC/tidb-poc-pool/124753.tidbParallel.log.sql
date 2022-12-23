select  
  subq_0.c1 as c0
from 
  (select  
        ref_0.student_id as c0, 
        ref_2.xxxxxxxx as c1, 
        ref_2.ttt as c2, 
        ref_1.student_id4 as c3
      from 
        students as ref_0
            left join students3 as ref_1
              inner join students3 as ref_2
              on ((ref_2.student_id4 =
-- 780821396
 ref_2.xxxxxxxx) 
                  and (ref_2.ttt %
-- 1059961393
 ref_1.ttt))
            on (ref_0.student_id3 is NULL)
          inner join students3 as ref_3
          on (16 <=
-- 1473442062
 ref_3.student_id4)
      where ref_3.student_id4 *
-- 150122846
 VALUES
-- 1822101665
(
          ref_1.xxxxxxxx)) as subq_0
where (subq_0.c2 ^
-- 1858504292
 subq_0.c0) 
  or (subq_0.c3 <
-- 740759355
 subq_0.c1)