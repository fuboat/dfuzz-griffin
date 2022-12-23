select  
  subq_1.c7 as c0, 
  subq_1.c10 as c1
from 
  (select  
        63 as c0, 
        case when EXISTS (
            select  
                ref_1.xxxxxxxx as c0
              from 
                students3 as ref_1
              where ref_1.xxxxxxxx ^
-- 681586075
 subq_0.c6) then 6 else 6 end
           as c1, 
        subq_0.c8 as c2, 
        subq_0.c2 as c3, 
        subq_0.c10 as c4, 
        subq_0.c2 as c5, 
        coalesce(subq_0.c11,
          subq_0.c5) as c6, 
        decode
-- 1210197236
(
          subq_0.c7,
          subq_0.c0) as c7, 
        subq_0.c11 as c8, 
        subq_0.c0 as c9, 
        subq_0.c13 as c10, 
        subq_0.c7 as c11, 
        subq_0.c12 as c12, 
        subq_0.c6 as c13
      from 
        (select  
              ref_0.student_id2 as c0, 
              ref_0.student_id3 as c1, 
              ref_0.student_id3 as c2, 
              ref_0.student_id2 as c3, 
              ref_0.student_id2 as c4, 
              ref_0.student_id2 as c5, 
              (select ttt from students3)
                 as c6, 
              ref_0.student_id as c7, 
              ref_0.student_id2 as c8, 
              ref_0.student_id2 as c9, 
              ref_0.student_id2 as c10, 
              ref_0.student_id as c11, 
              ref_0.student_id2 as c12, 
              ref_0.student_id2 as c13
            from 
              students as ref_0
            where ref_0.student_id3 ^
-- 393429654
 null) as subq_0
      where subq_0.c11 is not NULL) as subq_1
where (subq_1.c13 =
-- 1175456773
 subq_1.c13) 
  and (subq_1.c13 XOR
-- 292667813
 subq_1.c13)