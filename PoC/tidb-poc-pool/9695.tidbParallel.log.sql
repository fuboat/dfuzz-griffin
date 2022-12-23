select  
  (select student_id from students)
     as c0, 
  subq_1.c2 as c1
from 
  (select  
          ref_1.student_id4 as c0, 
          ref_0.student_id as c1, 
          ref_1.xxxxxxxx as c2, 
          ref_0.student_id as c3, 
          ref_1.xxxxxxxx as c4, 
          ref_0.student_id2 as c5, 
          ref_1.student_id4 as c6, 
          (select student_id3 from students)
             as c7, 
          ref_1.ttt as c8, 
          ref_0.student_id3 as c9, 
          ref_1.ttt as c10, 
          ref_1.xxxxxxxx as c11
        from 
          students as ref_0
            right join students3 as ref_1
            on (ref_1.ttt &
-- 1548233367
 ref_1.xxxxxxxx)
        where (ref_1.ttt is not NULL) 
          or (ref_1.student_id4 is NULL)) as subq_0
    right join (select  
          ref_2.student_id2 as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id2 as c2, 
          ref_2.student_id2 as c3, 
          ref_2.student_id3 as c4
        from 
          students as ref_2
        where (select xxxxxxxx from students3)
             /
-- 1875335928
 null) as subq_1
    on (subq_0.c10 XOR
-- 873524566
 subq_0.c0)
where subq_0.c3 =
-- 2001229904
 case when VALUES
-- 280707300
(
        subq_0.c8) <
-- 165344818
 subq_0.c10 then subq_1.c2 else subq_1.c2 end
    