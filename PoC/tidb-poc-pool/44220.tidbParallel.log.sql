select  
  ref_2.ttt as c0, 
  ref_2.xxxxxxxx as c1, 
  subq_0.c2 as c2
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id as c2
          from 
            students as ref_0
          where ((select ttt from students3)
                 XOR
-- 643212957
 ref_0.student_id) 
            or (null LIKE
-- 1066926180
 ref_0.student_id2)) as subq_0
      inner join (select  
            ref_1.student_id2 as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id3 as c2, 
            33 as c3, 
            ref_1.student_id2 as c4, 
            96 as c5, 
            ref_1.student_id2 as c6
          from 
            students as ref_1
          where ((1=1)) 
            or (ref_1.student_id2 !=
-- 141319961
 null)) as subq_1
      on ((select xxxxxxxx from students3)
             &
-- 216125060
 null)
    left join students3 as ref_2
    on (subq_1.c5 %
-- 2114060442
 subq_1.c3)
where ((VALUES
-- 158526843
(
        subq_1.c2) !=
-- 1038455193
 ref_2.ttt) 
    and (subq_1.c4 >
-- 410193971
 subq_1.c3)) 
  or (ref_2.xxxxxxxx is NULL)