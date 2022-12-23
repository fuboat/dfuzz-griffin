select  
  subq_1.c15 as c0, 
  subq_0.c5 as c1
from 
  (select  
          ref_1.student_id2 as c0, 
          (select ttt from students3)
             as c1, 
          ref_1.student_id3 as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id3 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id2 as c6
        from 
          students as ref_0
            left join students as ref_1
            on ((1<>1))
        where (select xxxxxxxx from students3)
             ||
-- 524305153
 ref_0.student_id2) as subq_0
    left join (select  
          ref_2.xxxxxxxx as c0, 
          ref_2.ttt as c1, 
          ref_2.student_id4 as c2, 
          ref_2.ttt as c3, 
          ref_2.ttt as c4, 
          ref_2.xxxxxxxx as c5, 
          ref_2.student_id4 as c6, 
          ref_2.student_id4 as c7, 
          ref_2.xxxxxxxx as c8, 
          ref_2.xxxxxxxx as c9, 
          25 as c10, 
          ref_2.student_id4 as c11, 
          ref_2.xxxxxxxx as c12, 
          ref_2.student_id4 as c13, 
          ref_2.ttt as c14, 
          ref_2.xxxxxxxx as c15, 
          ref_2.ttt as c16
        from 
          students3 as ref_2
        where ref_2.student_id4 is not NULL) as subq_1
    on (subq_1.c14 >
-- 1197352298
 SHA2
-- 1606600117
(
          subq_1.c8,
          subq_0.c5))
where subq_1.c6 >=
-- 1329132133
 VALUES
-- 103827878
(
    subq_0.c1)