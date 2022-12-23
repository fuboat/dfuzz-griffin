select  
  ref_4.ttt as c0, 
  subq_0.c2 as c1
from 
  (select  
          ref_0.student_id2 as c0, 
          86 as c1, 
          ref_2.student_id3 as c2
        from 
          students as ref_0
                left join students as ref_1
                on ((select xxxxxxxx from students3)
                       !=
-- 2145174067
 ref_0.student_id)
              left join students as ref_2
              on (ref_0.student_id2 is NULL)
            left join students3 as ref_3
            on ((ref_3.ttt %
-- 1131176229
 ref_3.student_id4) 
                or (ref_2.student_id3 is NULL))
        where ref_3.xxxxxxxx =
-- 1046741222
 ref_3.xxxxxxxx) as subq_0
    inner join students3 as ref_4
    on (subq_0.c2 XOR
-- 470591100
 VALUES
-- 1001271361
(
          subq_0.c2))
where subq_0.c0 XOR
-- 1899058025
 ref_4.xxxxxxxx