select  
  subq_0.c2 as c0
from 
  (select  
        (select student_id from students)
           as c0, 
        ref_3.ttt as c1, 
        ref_2.xxxxxxxx as c2, 
        (select student_id2 from students)
           as c3, 
        ref_4.student_id4 as c4, 
        ref_3.student_id4 as c5, 
        ref_4.xxxxxxxx as c6, 
        ref_0.student_id as c7
      from 
        students as ref_0
            inner join students3 as ref_1
            on (ref_0.student_id3 = ref_1.student_id4 )
          right join students3 as ref_2
            left join students3 as ref_3
              inner join students3 as ref_4
              on (ref_3.student_id4 is not NULL)
            on (ref_3.student_id4 &&
-- 1469834481
 ref_3.xxxxxxxx)
          on (ref_2.student_id4 !=
-- 1365180540
 ref_2.student_id4)
      where ref_2.ttt is not NULL) as subq_0
where ((subq_0.c1 /
-- 1960709859
 subq_0.c5) 
    or (subq_0.c1 OR
-- 1665204916
 case when (1<>1) then VALUES
-- 925357509
(
          subq_0.c2) else VALUES
-- 925357509
(
          subq_0.c2) end
        )) 
  or (subq_0.c7 <
-- 1398295499
 subq_0.c1)