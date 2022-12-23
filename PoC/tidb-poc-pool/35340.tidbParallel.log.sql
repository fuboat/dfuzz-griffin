select  
  ref_2.ttt as c0, 
  subq_1.c6 as c1, 
  subq_1.c3 as c2, 
  coalesce(subq_1.c6,
    ref_2.student_id4) as c3
from 
  (select  
          subq_0.c0 as c0, 
          subq_0.c0 as c1, 
          subq_0.c0 as c2, 
          subq_0.c0 as c3, 
          subq_0.c0 as c4, 
          subq_0.c0 as c5, 
          subq_0.c0 as c6
        from 
          (select  
                ref_1.student_id4 as c0
              from 
                students3 as ref_0
                  left join students3 as ref_1
                  on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
              where ref_0.student_id4 <>
-- 1136442324
 ref_1.xxxxxxxx) as subq_0
        where 95 is NULL) as subq_1
    left join students3 as ref_2
    on (ref_2.xxxxxxxx >=
-- 991571080
 ref_2.xxxxxxxx)
where BENCHMARK
-- 1711128155
(
    case when (select ttt from students3)
           is NULL then ref_2.ttt else ref_2.ttt end
      ,
    subq_1.c3) &
-- 818837669
 VALUES
-- 1364820710
(
    ref_2.xxxxxxxx)