select  
  subq_1.c2 as c0, 
  subq_1.c8 as c1, 
  coalesce(subq_1.c0,
    subq_1.c2) as c2, 
  case when subq_1.c9 OR
-- 2058381670
 subq_1.c9 then subq_1.c1 else subq_1.c1 end
     as c3, 
  subq_1.c0 as c4
from 
  (select  
        ref_0.student_id as c0, 
        100 as c1, 
        subq_0.c3 as c2, 
        subq_0.c1 as c3, 
        subq_0.c1 as c4, 
        ref_0.student_id as c5, 
        ref_0.student_id as c6, 
        (select student_id from students)
           as c7, 
        subq_0.c0 as c8, 
        subq_0.c2 as c9
      from 
        students as ref_0
          left join (select  
                ref_1.student_id4 as c0, 
                ref_1.student_id4 as c1, 
                ref_1.ttt as c2, 
                ref_1.student_id4 as c3, 
                ref_1.student_id4 as c4, 
                ref_1.ttt as c5, 
                ref_1.student_id4 as c6
              from 
                students3 as ref_1
              where ref_1.student_id4 is not NULL) as subq_0
          on (subq_0.c5 =
-- 1349933399
 subq_0.c0)
      where EXISTS (
        select  
            subq_0.c3 as c0, 
            ref_0.student_id3 as c1, 
            ref_2.xxxxxxxx as c2, 
            ref_0.student_id2 as c3, 
            ref_0.student_id as c4, 
            91 as c5, 
            ref_2.xxxxxxxx as c6, 
            subq_0.c6 as c7, 
            ref_0.student_id3 as c8, 
            66 as c9
          from 
            students3 as ref_2
          where subq_0.c3 ^
-- 1215817075
 ref_2.ttt)) as subq_1
where subq_1.c9 &
-- 2110518776
 VALUES
-- 2044037603
(
    subq_1.c9)