select  
  subq_0.c1 as c0
from 
  (select  
        ref_0.ttt as c0, 
        ref_1.student_id3 as c1, 
        ref_0.ttt as c2, 
        ref_0.student_id4 as c3, 
        coalesce(ref_0.xxxxxxxx,
          ref_0.xxxxxxxx) as c4, 
        ref_0.xxxxxxxx as c5, 
        ref_0.xxxxxxxx as c6, 
        ref_1.student_id as c7, 
        ref_0.xxxxxxxx as c8
      from 
        students3 as ref_0
          left join students as ref_1
          on (ref_1.student_id &
-- 233920316
 ref_0.xxxxxxxx)
      where ref_0.ttt is NULL) as subq_0
where case when subq_0.c0 ^
-- 1370175171
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
     *
-- 693240337
 VALUES
-- 818213828
(
    subq_0.c1)