select  
  coalesce(subq_0.c2,
    case when subq_0.c1 is NULL then subq_0.c2 else subq_0.c2 end
      ) as c0, 
  subq_0.c2 as c1, 
  subq_0.c2 as c2
from 
  (select  
        ref_4.xxxxxxxx as c0, 
        ref_1.student_id4 as c1, 
        ref_3.ttt as c2
      from 
        students3 as ref_0
          inner join students3 as ref_1
              inner join students3 as ref_2
                inner join students3 as ref_3
                on (ref_3.xxxxxxxx is NULL)
              on (ref_2.xxxxxxxx is NULL)
            right join students3 as ref_4
              inner join students3 as ref_5
              on (ref_4.student_id4 = ref_5.student_id4 )
            on (ref_3.ttt = ref_5.ttt )
          on (ref_0.ttt >
-- 1896306640
 ref_5.xxxxxxxx)
      where ref_1.student_id4 is NULL) as subq_0
where (subq_0.c2 is not NULL) 
  or (subq_0.c1 *
-- 1760243555
 VALUES
-- 790287828
(
      subq_0.c2))