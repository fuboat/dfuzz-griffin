select  
  nullif((select ttt from students3)
      ,
    subq_0.c5) as c0
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_0.student_id4 as c1, 
        ref_0.xxxxxxxx as c2, 
        ref_0.ttt as c3, 
        ref_0.xxxxxxxx as c4, 
        ref_1.ttt as c5, 
        ref_1.student_id4 as c6, 
        ref_1.student_id4 as c7, 
        ref_0.xxxxxxxx as c8
      from 
        students3 as ref_0
          right join students3 as ref_1
          on (ref_0.ttt = ref_1.ttt )
      where (VALUES
-- 1603135659
(
            ref_1.ttt) XOR
-- 537430026
 ref_0.student_id4) 
        and ((ref_1.xxxxxxxx is not NULL) 
          and ((ref_0.ttt AND
-- 1253757415
 ref_1.student_id4) 
            or (((1<>1)) 
              or (ref_0.xxxxxxxx ||
-- 1635628848
 ref_1.student_id4))))) as subq_0
where subq_0.c3 MOD
-- 1894414408
 subq_0.c2