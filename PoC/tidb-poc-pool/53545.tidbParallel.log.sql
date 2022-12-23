select  
  subq_0.c24 as c0, 
  subq_0.c2 as c1
from 
  (select  
        ref_0.ttt as c0, 
        ref_3.student_id2 as c1, 
        ref_0.student_id4 as c2, 
        ref_0.student_id4 as c3, 
        ref_0.student_id4 as c4, 
        ref_3.student_id2 as c5, 
        ref_3.student_id2 as c6, 
        ref_2.xxxxxxxx as c7, 
        ref_3.student_id3 as c8, 
        ref_0.student_id4 as c9, 
        ref_3.student_id as c10, 
        ref_3.student_id as c11, 
        ref_3.student_id as c12, 
        30 as c13, 
        DATEDIFF
-- 912202400
(
          ref_0.ttt,
          ref_1.student_id3) as c14, 
        ref_3.student_id as c15, 
        ref_0.student_id4 as c16, 
        ref_1.student_id3 as c17, 
        ref_3.student_id as c18, 
        ref_2.xxxxxxxx as c19, 
        ref_3.student_id2 as c20, 
        ref_0.student_id4 as c21, 
        ref_1.student_id2 as c22, 
        ref_0.ttt as c23, 
        ref_0.ttt as c24, 
        case when ref_0.ttt is NULL then ref_3.student_id3 else ref_3.student_id3 end
           as c25, 
        ref_1.student_id3 as c26, 
        37 as c27
      from 
        students3 as ref_0
            inner join students as ref_1
            on ((1<>1))
          inner join students3 as ref_2
            left join students as ref_3
            on ((select ttt from students3)
                   is not NULL)
          on ((ref_2.ttt <>
-- 727895322
 ref_1.student_id2) 
              and (ref_0.xxxxxxxx is NULL))
      where ref_0.xxxxxxxx ^
-- 718523539
 VALUES
-- 454085539
(
          ref_0.xxxxxxxx)) as subq_0
where (1=1)