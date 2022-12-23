select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  case when subq_0.c0 is not NULL then case when nullif((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) AND
-- 295684475
 53 then (select student_id2 from students)
         else (select student_id2 from students)
         end
       else case when nullif((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) AND
-- 295684475
 53 then (select student_id2 from students)
         else (select student_id2 from students)
         end
       end
     as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  (select student_id4 from students3)
     as c11, 
  80 as c12, 
  (select xxxxxxxx from students3)
     as c13
from 
  (select  
        ref_2.ttt as c0
      from 
        students3 as ref_0
          inner join students3 as ref_1
            left join students3 as ref_2
            on ((ref_1.student_id4 LIKE
-- 1062057539
 ref_2.student_id4) 
                and ((select xxxxxxxx from students3)
                     *
-- 487986777
 ref_2.ttt))
          on (((ref_1.student_id4 &
-- 360140678
 ref_1.ttt) 
                or ((1=1))) 
              and (ref_1.ttt LIKE
-- 662177809
 ref_1.ttt))
      where ref_2.xxxxxxxx is NULL) as subq_0
where VALUES
-- 1549292991
(
    subq_0.c0) |
-- 1307213474
 subq_0.c0