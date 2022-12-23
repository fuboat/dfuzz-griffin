select  
  coalesce(subq_0.c0,
    subq_0.c0) as c0
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        ref_0.ttt as c1, 
        81 as c2, 
        ref_0.student_id4 as c3, 
        ref_0.xxxxxxxx as c4, 
        case when (ref_2.student_id3 OR
-- 814191483
 ref_0.xxxxxxxx) 
            or (ref_3.xxxxxxxx is not NULL) then ref_1.student_id else ref_1.student_id end
           as c5, 
        ref_2.student_id3 as c6, 
        ref_0.student_id4 as c7, 
        case when ref_0.xxxxxxxx is not NULL then (select student_id4 from students3)
             else (select student_id4 from students3)
             end
           as c8, 
        ref_3.ttt as c9, 
        ref_0.xxxxxxxx as c10
      from 
        students3 as ref_0
              inner join students as ref_1
              on (ref_0.student_id4 = ref_1.student_id )
            right join students as ref_2
            on ((89 AND
-- 1642880241
 ref_0.xxxxxxxx) 
                or ((ref_2.student_id3 ||
-- 1956541403
 ref_0.xxxxxxxx) 
                  and (6 >
-- 998566238
 96)))
          right join students3 as ref_3
          on (ref_3.ttt AND
-- 760761835
 ref_3.ttt)
      where (1=1)) as subq_0
where VALUES
-- 107578506
(
    subq_0.c10) &
-- 996152581
 subq_0.c1