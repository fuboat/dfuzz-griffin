select  
  subq_0.c0 as c0
from 
  (select  
        ref_2.student_id as c0, 
        ref_1.student_id as c1, 
        ref_0.student_id4 as c2, 
        ref_1.student_id as c3, 
        ref_0.ttt as c4, 
        ref_2.student_id2 as c5, 
        ref_2.student_id as c6, 
        ref_2.student_id2 as c7
      from 
        students3 as ref_0
            left join students as ref_1
            on (((1=1)) 
                and (ref_0.xxxxxxxx &
-- 875717581
 ref_0.xxxxxxxx))
          inner join students as ref_2
          on (((1=1)) 
              or ((ref_0.ttt OR
-- 1430304607
 ref_1.student_id) 
                and (ref_0.xxxxxxxx ||
-- 766004082
 ref_0.xxxxxxxx)))
      where (1=1)) as subq_0
where VALUES
-- 191860517
(
    subq_0.c5) /
-- 1410151948
 case when (subq_0.c4 *
-- 674087531
 subq_0.c7) 
      and ((select xxxxxxxx from students3)
           is not NULL) then subq_0.c5 else subq_0.c5 end
    