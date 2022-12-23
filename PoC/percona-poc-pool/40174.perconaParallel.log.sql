select  
  subq_1.c4 as c0, 
  subq_1.c1 as c1
from 
  (select  
        subq_0.c5 as c0, 
        subq_0.c13 as c1, 
        subq_0.c5 as c2, 
        subq_0.c9 as c3, 
        subq_0.c5 as c4, 
        subq_0.c7 as c5, 
        (select student_id4 from students3)
           as c6, 
        subq_0.c2 as c7, 
        subq_0.c14 as c8, 
        subq_0.c11 as c9, 
        subq_0.c11 as c10, 
        case when ((1=1)) 
            or (EXISTS (
              select  
                  58 as c0
                from 
                  students as ref_1
                where subq_0.c15 ||
-- 1281842852
 subq_0.c15)) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           as c11, 
        (select student_id from students)
           as c12
      from 
        (select  
              (select student_id3 from students)
                 as c0, 
              ref_0.student_id as c1, 
              ref_0.student_id3 as c2, 
              ref_0.student_id2 as c3, 
              ref_0.student_id as c4, 
              ref_0.student_id2 as c5, 
              ref_0.student_id2 as c6, 
              ref_0.student_id as c7, 
              ref_0.student_id2 as c8, 
              ref_0.student_id as c9, 
              ref_0.student_id2 as c10, 
              ref_0.student_id3 as c11, 
              ref_0.student_id2 as c12, 
              ref_0.student_id as c13, 
              ref_0.student_id2 as c14, 
              (select ttt from students3)
                 as c15, 
              ref_0.student_id3 as c16, 
              ref_0.student_id3 as c17
            from 
              students as ref_0
            where null <=
-- 1337249948
 ref_0.student_id2) as subq_0
      where subq_0.c15 %
-- 1605417393
 subq_0.c15) as subq_1
where (select xxxxxxxx from students3)
     is NULL