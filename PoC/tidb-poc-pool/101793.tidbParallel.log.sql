select  
  subq_0.c6 as c0
from 
  (select  
        ref_0.ttt as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_3.student_id2 as c2, 
        ref_1.student_id4 as c3, 
        ref_2.ttt as c4, 
        ref_0.ttt as c5, 
        ref_2.ttt as c6
      from 
        students3 as ref_0
            right join students3 as ref_1
              right join students3 as ref_2
              on (ref_1.xxxxxxxx %
-- 1894568290
 ref_1.ttt)
            on (ref_0.ttt is not NULL)
          inner join students as ref_3
          on ((select xxxxxxxx from students3)
                 is not NULL)
      where ref_2.ttt LIKE
-- 1543891187
 null) as subq_0
where subq_0.c1 OR
-- 1956246677
 coalesce(VALUES
-- 1830354908
(
      subq_0.c1),
    subq_0.c1)