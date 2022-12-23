select  
  subq_0.c0 as c0, 
  (select student_id from students)
     as c1, 
  (select student_id2 from students)
     as c2
from 
  (select  
        ref_2.student_id4 as c0
      from 
        students3 as ref_0
          left join students3 as ref_1
            left join students3 as ref_2
            on (ref_2.ttt MOD
-- 875147163
 ref_1.ttt)
          on (ref_0.ttt = ref_1.ttt )
      where ref_1.xxxxxxxx >=
-- 1587504579
 ref_1.student_id4) as subq_0
where ((1<>1)) 
  or ((VALUES
-- 414447381
(
        subq_0.c0) is NULL) 
    or (case when nullif(subq_0.c0,
            subq_0.c0) is NULL then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         >
-- 249322792
 case when subq_0.c0 is NULL then case when subq_0.c0 |
-- 1150387176
 (select xxxxxxxx from students3)
               then null else null end
           else case when subq_0.c0 |
-- 1150387176
 (select xxxxxxxx from students3)
               then null else null end
           end
        ))