select  
  subq_0.c4 as c0, 
  subq_0.c1 as c1, 
  subq_0.c6 as c2, 
  subq_0.c12 as c3, 
  subq_0.c1 as c4
from 
  (select  
        case when ref_2.ttt &&
-- 766991927
 ref_1.student_id3 then ref_0.student_id else ref_0.student_id end
           as c0, 
        ref_1.student_id2 as c1, 
        ref_0.student_id3 as c2, 
        ref_0.student_id as c3, 
        ref_4.student_id as c4, 
        ref_0.student_id3 as c5, 
        ref_1.student_id as c6, 
        ref_2.xxxxxxxx as c7, 
        ref_2.ttt as c8, 
        ref_1.student_id2 as c9, 
        ref_4.student_id3 as c10, 
        ref_0.student_id as c11, 
        ref_2.student_id4 as c12, 
        ref_1.student_id as c13
      from 
        students as ref_0
          right join students as ref_1
              right join students3 as ref_2
              on (EXISTS (
                  select  
                      ref_2.xxxxxxxx as c0
                    from 
                      students3 as ref_3
                    where (1=1)))
            right join students as ref_4
            on (ref_2.xxxxxxxx /
-- 1087130583
 ref_2.ttt)
          on ((1<>1))
      where ref_0.student_id3 <>
-- 148477592
 ref_2.student_id4) as subq_0
where subq_0.c4 XOR
-- 1129656473
 VALUES
-- 208048808
(
    subq_0.c7)