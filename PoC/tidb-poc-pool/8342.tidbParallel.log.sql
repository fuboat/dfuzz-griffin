select  
  subq_0.c2 as c0, 
  nullif(subq_0.c2,
    subq_0.c0) as c1, 
  subq_0.c1 as c2
from 
  (select  
        ref_1.ttt as c0, 
        ref_4.xxxxxxxx as c1, 
        ref_5.ttt as c2, 
        (select ttt from students3)
           as c3, 
        ref_3.student_id as c4
      from 
        students3 as ref_0
          right join students3 as ref_1
              right join students as ref_2
              on (ref_2.student_id is NULL)
            left join students as ref_3
                inner join students3 as ref_4
                on ((1=1))
              inner join students3 as ref_5
              on (ref_5.ttt &
-- 414930983
 null)
            on (ref_4.xxxxxxxx is NULL)
          on (((1=1)) 
              or ((1=1)))
      where ref_5.student_id4 >
-- 560130791
 ref_4.ttt) as subq_0
where (subq_0.c4 XOR
-- 287581221
 VALUES
-- 710571677
(
      subq_0.c1)) 
  or (subq_0.c1 is NULL)