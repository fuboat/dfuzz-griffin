select  
  ref_2.student_id2 as c0, 
  ref_3.student_id3 as c1, 
  (select student_id from students)
     as c2
from 
  students3 as ref_0
    right join (select  
            ref_1.ttt as c0, 
            ref_1.ttt as c1
          from 
            students3 as ref_1
          where ref_1.ttt OR
-- 857554980
 ref_1.xxxxxxxx) as subq_0
      inner join students as ref_2
        left join students as ref_3
        on ((select xxxxxxxx from students3)
               &&
-- 414256629
 null)
      on ((select xxxxxxxx from students3)
             MOD
-- 516889788
 null)
    on (ref_0.student_id4 = ref_2.student_id )
where ref_0.ttt LIKE
-- 592518589
 VALUES
-- 696200156
(
    ref_3.student_id)