select  
  subq_1.c0 as c0, 
  ADDTIME
-- 2119313729
(
    (select student_id4 from students3)
      ,
    subq_1.c3) as c1
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id3 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id3 as c7, 
          64 as c8
        from 
          students as ref_0
        where (select xxxxxxxx from students3)
             !=
-- 135878331
 ref_0.student_id) as subq_0
    left join (select  
          ref_1.xxxxxxxx as c0, 
          ref_1.student_id4 as c1, 
          ref_1.ttt as c2, 
          ref_1.xxxxxxxx as c3
        from 
          students3 as ref_1
        where ref_1.xxxxxxxx <=
-- 1465209411
 pow
-- 1791349535
(
            ref_1.xxxxxxxx,
            ref_1.ttt)) as subq_1
    on (subq_1.c0 ||
-- 1466164434
 subq_1.c2)
where subq_1.c2 *
-- 432980811
 VALUES
-- 1530929115
(
    subq_1.c1)