select  
  case when (subq_0.c1 |
-- 272020127
 (select ttt from students3)
          ) 
      and (subq_0.c3 =
-- 917679292
 null) then subq_0.c0 else subq_0.c0 end
     as c0
from 
  (select  
        ref_4.student_id2 as c0, 
        ref_3.student_id3 as c1, 
        ref_4.student_id3 as c2, 
        ref_0.xxxxxxxx as c3
      from 
        students3 as ref_0
            inner join students3 as ref_1
              right join students3 as ref_2
              on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
            on (ref_0.student_id4 = ref_2.student_id4 )
          inner join students as ref_3
            right join students as ref_4
            on (null <>
-- 1642548899
 null)
          on (ref_1.ttt <>
-- 1850952926
 ref_1.xxxxxxxx)
      where ref_3.student_id =
-- 780821396
 VALUES
-- 1517358825
(
          ref_4.student_id3)) as subq_0
where subq_0.c0 =
-- 324763920
 (select student_id from students)
    