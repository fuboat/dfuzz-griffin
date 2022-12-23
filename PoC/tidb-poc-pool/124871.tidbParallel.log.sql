select  
  case when subq_0.c6 is not NULL then subq_0.c3 else subq_0.c3 end
     as c0, 
  subq_0.c6 as c1, 
  subq_0.c0 as c2, 
  subq_0.c8 as c3, 
  subq_0.c1 as c4, 
  subq_0.c3 as c5, 
  subq_0.c8 as c6, 
  subq_0.c9 as c7, 
  subq_0.c4 as c8, 
  subq_0.c10 as c9, 
  subq_0.c4 as c10
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_0.ttt as c2, 
        ref_0.ttt as c3, 
        ref_0.ttt as c4, 
        ref_0.xxxxxxxx as c5, 
        case when ref_0.xxxxxxxx XOR
-- 487322260
 null then ref_0.ttt else ref_0.ttt end
           as c6, 
        ref_1.xxxxxxxx as c7, 
        ref_1.student_id4 as c8, 
        ref_1.xxxxxxxx as c9, 
        1 as c10, 
        (select student_id from students)
           as c11, 
        ref_0.ttt as c12
      from 
        students3 as ref_0
          right join students3 as ref_1
          on (ref_0.ttt /
-- 157385162
 ref_1.xxxxxxxx)
      where ref_1.xxxxxxxx >
-- 1918828264
 ref_1.ttt) as subq_0
where (subq_0.c2 <>
-- 630444973
 case when VALUES
-- 1015037779
(
          subq_0.c3) is NULL then subq_0.c12 else subq_0.c12 end
      ) 
  and (subq_0.c8 |
-- 257598665
 subq_0.c10)