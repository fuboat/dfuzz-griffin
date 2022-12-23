select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  33 as c4
from 
  (select  
        ref_2.student_id4 as c0
      from 
        students3 as ref_0
          right join students as ref_1
              inner join students3 as ref_2
              on (ref_1.student_id = ref_2.student_id4 )
            inner join students as ref_3
              inner join students3 as ref_4
                right join students as ref_5
                on (EXISTS (
                    select  
                        (select student_id from students)
                           as c0
                      from 
                        students as ref_6
                      where ref_5.student_id >=
-- 1350490027
 ref_4.student_id4))
              on (ref_3.student_id2 <
-- 424238335
 ref_4.student_id4)
            on (ref_2.xxxxxxxx is NULL)
          on (ref_0.student_id4 = ref_2.student_id4 )
      where ((1=1)) 
        and (ref_4.xxxxxxxx is NULL)) as subq_0
where (subq_0.c0 =
-- 596516649
 subq_0.c0) 
  or (subq_0.c0 <=
-- 719885386
 subq_0.c0)