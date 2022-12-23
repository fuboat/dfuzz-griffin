select  
  subq_0.c3 as c0, 
  subq_0.c3 as c1
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_2.xxxxxxxx as c1, 
        ref_1.student_id as c2, 
        ref_0.student_id2 as c3, 
        (select student_id from students)
           as c4, 
        ref_1.student_id3 as c5, 
        (select student_id2 from students)
           as c6, 
        ref_1.student_id3 as c7, 
        ref_0.student_id as c8, 
        ref_1.student_id2 as c9, 
        ref_0.student_id as c10, 
        ref_2.ttt as c11
      from 
        students as ref_0
          inner join students as ref_1
            right join students3 as ref_2
            on (ref_2.xxxxxxxx !=
-- 1801979802
 ref_2.xxxxxxxx)
          on (ref_2.xxxxxxxx =
-- 1065311705
 ref_2.ttt)
      where ((((1=1)) 
            or (87 >
-- 700108581
 ref_2.xxxxxxxx)) 
          or (ref_0.student_id2 <>
-- 2025187190
 (select xxxxxxxx from students3)
              )) 
        or (VALUES
-- 168420696
(
            ref_0.student_id2) >
-- 11614769
 ref_1.student_id3)) as subq_0
where subq_0.c1 ||
-- 1747844822
 subq_0.c1