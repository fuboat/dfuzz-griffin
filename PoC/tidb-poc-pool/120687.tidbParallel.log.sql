select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3
from 
  (select  
        ref_3.ttt as c0, 
        ref_3.xxxxxxxx as c1
      from 
        students3 as ref_0
          right join students3 as ref_1
              left join students as ref_2
              on (ref_2.student_id &
-- 1264095060
 ref_1.xxxxxxxx)
            inner join students3 as ref_3
            on (ref_3.xxxxxxxx /
-- 1939964443
 ref_1.ttt)
          on ((ref_3.xxxxxxxx *
-- 1911165193
 ref_1.ttt) 
              and (((select ttt from students3)
                     ||
-- 1502781486
 ref_1.xxxxxxxx) 
                or (ref_0.student_id4 >
-- 1927495994
 ref_0.ttt)))
      where ref_0.student_id4 &
-- 1264095060
 ref_1.xxxxxxxx) as subq_0
where (COALESCE
-- 1521740435
(
      (select student_id4 from students3)
        ,
      subq_0.c1) >
-- 1682085273
 VALUES
-- 335635625
(
      subq_0.c0)) 
  or (((select student_id4 from students3)
         <=
-- 1402586708
 subq_0.c0) 
    or ((subq_0.c0 ^
-- 1388391521
 subq_0.c1) 
      and ((78 %
-- 412776091
 (select student_id4 from students3)
            ) 
        and (subq_0.c0 *
-- 1373226340
 subq_0.c1))))