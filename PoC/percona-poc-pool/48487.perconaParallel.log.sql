select  
  subq_1.c7 as c0, 
  subq_1.c6 as c1, 
  subq_1.c11 as c2
from 
  (select  
        subq_0.c8 as c0, 
        subq_0.c2 as c1, 
        subq_0.c8 as c2, 
        subq_0.c7 as c3, 
        subq_0.c1 as c4, 
        subq_0.c4 as c5, 
        subq_0.c2 as c6, 
        subq_0.c3 as c7, 
        subq_0.c4 as c8, 
        subq_0.c4 as c9, 
        subq_0.c3 as c10, 
        subq_0.c1 as c11, 
        subq_0.c6 as c12, 
        subq_0.c2 as c13, 
        40 as c14, 
        subq_0.c7 as c15, 
        subq_0.c4 as c16, 
        subq_0.c1 as c17, 
        subq_0.c1 as c18, 
        subq_0.c2 as c19, 
        case when (EXISTS (
              select  
                  subq_0.c4 as c0, 
                  ref_1.student_id3 as c1, 
                  (select student_id3 from students)
                     as c2
                from 
                  students as ref_1
                where (1<>1))) 
            or ((1=1)) then 17 else 17 end
           as c20, 
        subq_0.c8 as c21
      from 
        (select  
              ref_0.student_id3 as c0, 
              ref_0.student_id2 as c1, 
              ref_0.student_id3 as c2, 
              ref_0.student_id3 as c3, 
              (select student_id from students)
                 as c4, 
              ref_0.student_id as c5, 
              ref_0.student_id3 as c6, 
              ref_0.student_id as c7, 
              ref_0.student_id3 as c8
            from 
              students as ref_0
            where (select xxxxxxxx from students3)
                 ||
-- 1640493773
 (select xxxxxxxx from students3)
                ) as subq_0
      where (subq_0.c8 MOD
-- 678084117
 (select ttt from students3)
            ) 
        or (subq_0.c4 =
-- 112544635
 (select xxxxxxxx from students3)
            )) as subq_1
where subq_1.c16 AND
-- 132899382
 null