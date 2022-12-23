select  
  subq_0.c1 as c0, 
  subq_0.c4 as c1
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_2.xxxxxxxx as c1, 
        ref_1.student_id as c2, 
        43 as c3, 
        61 as c4, 
        ref_1.student_id as c5
      from 
        students as ref_0
            left join students as ref_1
            on (ref_0.student_id2 is not NULL)
          left join students3 as ref_2
            right join students as ref_3
              left join students as ref_4
              on (EXISTS (
                  select  
                      ref_3.student_id as c0, 
                      90 as c1, 
                      ref_3.student_id3 as c2, 
                      ref_3.student_id as c3
                    from 
                      students3 as ref_5
                    where ref_5.ttt is NULL))
            on (ref_3.student_id2 <
-- 353095589
 ref_2.xxxxxxxx)
          on (((1<>1)) 
              and (ref_2.ttt AND
-- 734942923
 ref_2.xxxxxxxx))
      where ref_2.ttt <
-- 1136968674
 ref_0.student_id) as subq_0
where VALUES
-- 1158971270
(
    subq_0.c1) <=
-- 1079945681
 subq_0.c5