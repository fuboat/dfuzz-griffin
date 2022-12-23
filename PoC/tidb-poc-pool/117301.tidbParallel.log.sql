select  
  subq_1.c2 as c0, 
  LOAD_FILE
-- 802528136
(
    nullif(subq_1.c0,
      subq_1.c0)) as c1
from 
  (select  
        ref_1.student_id4 as c0, 
        subq_0.c1 as c1, 
        subq_0.c0 as c2, 
        ref_1.xxxxxxxx as c3, 
        subq_0.c4 as c4
      from 
        (select  
                ref_0.xxxxxxxx as c0, 
                ref_0.ttt as c1, 
                ref_0.xxxxxxxx as c2, 
                ref_0.ttt as c3, 
                ref_0.xxxxxxxx as c4, 
                ref_0.ttt as c5
              from 
                students3 as ref_0
              where (ref_0.student_id4 OR
-- 1456764098
 ref_0.ttt) 
                or (ref_0.xxxxxxxx &
-- 613418791
 ref_0.student_id4)) as subq_0
          left join students3 as ref_1
          on (subq_0.c0 %
-- 258493785
 subq_0.c4)
      where (ref_1.ttt <
-- 685549484
 subq_0.c0) 
        or (VALUES
-- 546299808
(
            subq_0.c4) *
-- 373768766
 null)) as subq_1
where (subq_1.c1 OR
-- 2111866225
 coalesce(subq_1.c0,
      subq_1.c0)) 
  and (coalesce(case when (((1=1)) 
            or ((1<>1))) 
          or (subq_1.c1 =
-- 121101940
 subq_1.c1) then subq_1.c3 else subq_1.c3 end
        ,
      subq_1.c2) <
-- 2045165483
 subq_1.c3)