select  
  ref_1.student_id3 as c0, 
  IS_IPV4
-- 1533586405
(
    subq_0.c1) as c1
from 
  students as ref_0
      left join students as ref_1
      on (ref_0.student_id2 = ref_1.student_id )
    left join (select  
          ref_2.xxxxxxxx as c0, 
          ref_2.ttt as c1, 
          ref_2.student_id4 as c2, 
          (select student_id2 from students)
             as c3
        from 
          students3 as ref_2
        where ref_2.xxxxxxxx >
-- 1883016110
 ref_2.student_id4) as subq_0
    on (ref_1.student_id is not NULL)
where VALUES
-- 1002918943
(
    subq_0.c0) <=
-- 1498664542
 ref_1.student_id