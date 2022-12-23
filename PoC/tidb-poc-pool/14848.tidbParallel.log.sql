select  
  subq_0.c0 as c0, 
  (select student_id4 from students3)
     as c1, 
  subq_0.c1 as c2
from 
  (select  
        ref_3.student_id4 as c0, 
        ref_6.student_id2 as c1
      from 
        students as ref_0
              left join students3 as ref_1
              on (ref_0.student_id = ref_1.student_id4 )
            right join students3 as ref_2
                inner join students3 as ref_3
                on ((1=1))
              right join students3 as ref_4
                right join students as ref_5
                on (ref_4.student_id4 = ref_5.student_id )
              on (ref_4.xxxxxxxx AND
-- 849416753
 (select xxxxxxxx from students3)
                    )
            on (ref_1.student_id4 >
-- 1245847382
 ref_3.student_id4)
          inner join students as ref_6
          on (ref_4.xxxxxxxx is NULL)
      where ref_1.xxxxxxxx is not NULL) as subq_0
where VALUES
-- 1047781902
(
    subq_0.c0) >
-- 453222190
 subq_0.c1