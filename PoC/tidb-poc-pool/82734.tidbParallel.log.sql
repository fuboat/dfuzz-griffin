select  
  subq_0.c0 as c0
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2
        from 
          students as ref_0
        where (1=1)) as subq_0
    inner join (select  
            ref_1.ttt as c0
          from 
            students3 as ref_1
          where ref_1.ttt is not NULL) as subq_1
      right join (select  
            ref_2.ttt as c0, 
            ref_3.student_id as c1, 
            ref_3.student_id as c2, 
            ref_2.ttt as c3, 
            ref_2.xxxxxxxx as c4, 
            ref_2.ttt as c5, 
            ref_2.xxxxxxxx as c6
          from 
            students3 as ref_2
              right join students as ref_3
              on (((ref_3.student_id2 is not NULL) 
                    and (ref_3.student_id2 /
-- 961671582
 ref_3.student_id3)) 
                  or (ref_2.student_id4 %
-- 915136302
 ref_3.student_id2))
          where (1=1)) as subq_2
      on (subq_2.c0 is NULL)
    on ((subq_2.c4 ^
-- 677776187
 subq_2.c6) 
        and ((select ttt from students3)
             <
-- 1902942293
 subq_2.c3))
where subq_0.c1 !=
-- 241882304
 VALUES
-- 368079945
(
    subq_2.c2)