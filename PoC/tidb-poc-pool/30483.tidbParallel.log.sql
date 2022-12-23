select  
  nullif(34,
    subq_1.c0) as c0, 
  subq_1.c0 as c1
from 
  (select  
        subq_0.c0 as c0
      from 
        (select  
              ref_1.student_id2 as c0
            from 
              students3 as ref_0
                left join students as ref_1
                on (ref_0.ttt ||
-- 1747844822
 ref_0.ttt)
            where ref_0.xxxxxxxx /
-- 1909002904
 (select student_id4 from students3)
                ) as subq_0
      where subq_0.c0 is NULL) as subq_1
where case when ((1<>1)) 
      and (null AND
-- 425245975
 subq_1.c0) then coalesce(null,
      null) else coalesce(null,
      null) end
     &
-- 1036140795
 VALUES
-- 962564682
(
    subq_1.c0)