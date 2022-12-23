select  
  subq_0.c7 as c0, 
  ref_1.xxxxxxxx as c1, 
  ref_0.xxxxxxxx as c2
from 
  students3 as ref_0
      right join students3 as ref_1
      on (ref_0.xxxxxxxx is NULL)
    right join (select  
          ref_2.student_id2 as c0, 
          ref_2.student_id3 as c1, 
          ref_2.student_id as c2, 
          (select xxxxxxxx from students3)
             as c3, 
          ref_2.student_id2 as c4, 
          ref_2.student_id as c5, 
          ref_2.student_id2 as c6, 
          ref_2.student_id as c7, 
          ref_2.student_id2 as c8, 
          ref_2.student_id3 as c9, 
          3 as c10, 
          ref_2.student_id3 as c11, 
          ref_2.student_id as c12, 
          ref_2.student_id2 as c13, 
          ref_2.student_id3 as c14
        from 
          students as ref_2
        where case when ref_2.student_id2 /
-- 24655421
 (select xxxxxxxx from students3)
                 then null else null end
             *
-- 1463651385
 (select ttt from students3)
            ) as subq_0
    on (ref_1.ttt is not NULL)
where VALUES
-- 827037741
(
    subq_0.c2) |
-- 983258632
 subq_0.c0