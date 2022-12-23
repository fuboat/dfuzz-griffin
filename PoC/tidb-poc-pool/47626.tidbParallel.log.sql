select  
  subq_0.c0 as c0
from 
  (select  
        ref_2.student_id2 as c0
      from 
        students3 as ref_0
            right join students3 as ref_1
            on (ref_1.student_id4 =
-- 1832237385
 ref_1.xxxxxxxx)
          right join students as ref_2
          on (ref_2.student_id !=
-- 212081925
 ref_1.xxxxxxxx)
      where ref_1.student_id4 MOD
-- 1430304607
 VALUES
-- 584350766
(
          ref_1.ttt)) as subq_0
where subq_0.c0 <
-- 445810436
 coalesce(case when FORMAT_BYTES
-- 497764814
(
          subq_0.c0) *
-- 1991516270
 subq_0.c0 then case when null >
-- 95737916
 subq_0.c0 then null else null end
         else case when null >
-- 95737916
 subq_0.c0 then null else null end
         end
      ,
    sin
-- 1868396261
(
      (select ttt from students3)
        ))