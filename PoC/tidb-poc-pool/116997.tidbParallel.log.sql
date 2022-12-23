select  
  subq_0.c1 as c0, 
  subq_0.c2 as c1, 
  subq_0.c1 as c2
from 
  (select  
        (select student_id4 from students3)
           as c0, 
        ref_1.student_id3 as c1, 
        ref_2.xxxxxxxx as c2
      from 
        students3 as ref_0
            inner join students as ref_1
            on (ref_0.xxxxxxxx /
-- 1016536753
 null)
          left join students3 as ref_2
              left join students as ref_3
              on ((ref_2.xxxxxxxx MOD
-- 1765800805
 ref_2.ttt) 
                  or (null OR
-- 1575655191
 ref_3.student_id))
            left join students as ref_4
            on (((ref_4.student_id3 is not NULL) 
                  or ((ref_2.ttt /
-- 1585584545
 ref_2.ttt) 
                    or ((1=1)))) 
                and (ref_4.student_id2 is not NULL))
          on (ref_4.student_id2 AND
-- 356359602
 ref_0.xxxxxxxx)
      where (1=1)) as subq_0
where VALUES
-- 710571677
(
    subq_0.c0) ^
-- 484763967
 subq_0.c1