select  
  subq_0.c4 as c0, 
  ref_0.xxxxxxxx as c1
from 
  students3 as ref_0
    left join (select  
          ref_1.student_id3 as c0, 
          ref_1.student_id2 as c1, 
          ref_1.student_id2 as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id2 as c4, 
          ref_1.student_id3 as c5, 
          3 as c6, 
          ref_1.student_id3 as c7, 
          ref_1.student_id2 as c8, 
          ref_1.student_id3 as c9, 
          ref_1.student_id2 as c10, 
          ref_1.student_id3 as c11, 
          (select xxxxxxxx from students3)
             as c12, 
          ref_1.student_id2 as c13, 
          ref_1.student_id3 as c14
        from 
          students as ref_1
        where ref_1.student_id2 OR
-- 1095966189
 null) as subq_0
    on (ref_0.ttt is not NULL)
where nullif(VALUES
-- 395738724
(
      subq_0.c6),
    subq_0.c1) <
-- 1012502954
 ref_0.ttt