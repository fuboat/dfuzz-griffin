select  
  subq_0.c4 as c0
from 
  (select  
        ref_3.ttt as c0, 
        ref_1.student_id2 as c1, 
        ref_0.ttt as c2, 
        ref_2.student_id3 as c3, 
        ref_0.student_id4 as c4
      from 
        students3 as ref_0
          inner join students as ref_1
              inner join students as ref_2
              on (ref_2.student_id3 AND
-- 1987563924
 2)
            right join students3 as ref_3
            on (ref_3.ttt >=
-- 1083651148
 ref_1.student_id)
          on (ref_0.ttt = ref_3.ttt )
      where ref_1.student_id XOR
-- 2055825325
 VALUES
-- 1694978850
(
          ref_3.xxxxxxxx)) as subq_0
where null MOD
-- 436877981
 nullif(null,
    case when subq_0.c0 is not NULL then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      )