select  
  subq_0.c8 as c0, 
  subq_0.c11 as c1, 
  subq_0.c13 as c2, 
  subq_1.c0 as c3
from 
  students3 as ref_0
    inner join (select  
            ref_1.student_id as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id3 as c2, 
            ref_1.student_id2 as c3, 
            ref_1.student_id2 as c4, 
            ref_1.student_id2 as c5, 
            ref_1.student_id3 as c6, 
            26 as c7, 
            ref_1.student_id as c8, 
            17 as c9, 
            ref_1.student_id3 as c10, 
            ref_1.student_id as c11, 
            ref_1.student_id as c12, 
            ref_1.student_id2 as c13, 
            ref_1.student_id as c14, 
            ref_1.student_id2 as c15, 
            ref_1.student_id2 as c16, 
            ref_1.student_id2 as c17, 
            ref_1.student_id as c18, 
            ref_1.student_id2 as c19, 
            ref_1.student_id3 as c20, 
            ref_1.student_id as c21, 
            ref_1.student_id as c22, 
            ref_1.student_id2 as c23, 
            ref_1.student_id as c24
          from 
            students as ref_1
          where (select ttt from students3)
               XOR
-- 1443908254
 null) as subq_0
      left join (select  
            ref_2.student_id2 as c0
          from 
            students as ref_2
          where (1=1)) as subq_1
      on (subq_0.c2 XOR
-- 2055825325
 pow
-- 718157576
(
            null,
            null))
    on (((1=1)) 
        and ((1<>1)))
where ref_0.xxxxxxxx <
-- 670272225
 VALUES
-- 2084261667
(
    ref_0.xxxxxxxx)