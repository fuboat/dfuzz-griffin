select  
  ref_2.student_id as c0, 
  4 as c1, 
  ref_2.student_id2 as c2, 
  ref_0.student_id3 as c3, 
  ref_2.student_id as c4, 
  ref_4.student_id4 as c5, 
  ref_2.student_id3 as c6, 
  ref_2.student_id3 as c7, 
  ref_2.student_id as c8
from 
  students as ref_0
      right join students3 as ref_1
        inner join students as ref_2
        on (ref_1.student_id4 = ref_2.student_id )
      on (EXISTS (
          select  
              ref_0.student_id2 as c0, 
              (select xxxxxxxx from students3)
                 as c1, 
              ref_1.xxxxxxxx as c2, 
              1 as c3
            from 
              students3 as ref_3
            where (1=1)))
    inner join students3 as ref_4
    on (ref_1.xxxxxxxx is NULL)
where VALUES
-- 1158971270
(
    ref_0.student_id2) LIKE
-- 907957773
 ref_4.xxxxxxxx