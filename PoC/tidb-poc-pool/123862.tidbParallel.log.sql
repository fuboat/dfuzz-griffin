select  
  subq_0.c8 as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_4.student_id as c0, 
        ref_0.ttt as c1, 
        ref_1.student_id3 as c2, 
        ref_1.student_id2 as c3, 
        ref_0.xxxxxxxx as c4, 
        NULLIF
-- 1993119007
(
          (select student_id4 from students3)
            ,
          ref_4.student_id2) as c5, 
        ref_2.student_id2 as c6, 
        ref_4.student_id2 as c7, 
        VALUES
-- 501156306
(
          ref_5.ttt) as c8, 
        ref_2.student_id as c9, 
        ref_2.student_id as c10
      from 
        students3 as ref_0
              left join students as ref_1
              on (null !=
-- 1038455193
 ref_1.student_id)
            inner join students as ref_2
            on (ref_0.ttt ^
-- 2015300301
 ref_0.xxxxxxxx)
          left join students as ref_3
              right join students as ref_4
              on ((1<>1))
            inner join students3 as ref_5
            on (ref_5.ttt %
-- 1900375786
 ref_5.xxxxxxxx)
          on (ref_5.xxxxxxxx !=
-- 1062740061
 ref_0.xxxxxxxx)
      where ((ref_5.xxxxxxxx >
-- 1900337754
 ref_4.student_id) 
          or (ref_0.xxxxxxxx <
-- 852144106
 ref_5.xxxxxxxx)) 
        or (ref_2.student_id3 OR
-- 40360293
 ref_4.student_id)) as subq_0
where ((subq_0.c5 AND
-- 1117248527
 subq_0.c8) 
    or ((subq_0.c7 LIKE
-- 571137384
 subq_0.c6) 
      or (subq_0.c3 ^
-- 483911450
 subq_0.c5))) 
  or (subq_0.c7 XOR
-- 1399420311
 subq_0.c5)