select  
  subq_0.c3 as c0, 
  (select student_id4 from students3)
     as c1, 
  case when ((subq_0.c21 XOR
-- 1385367623
 subq_0.c24) 
        and ((1=1))) 
      and ((subq_0.c2 OR
-- 1545658208
 subq_0.c11) 
        and (subq_0.c7 =
-- 1143534619
 subq_0.c2)) then subq_0.c9 else subq_0.c9 end
     as c2, 
  subq_0.c15 as c3
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_0.ttt as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_0.ttt as c4, 
        9 as c5, 
        ref_1.student_id4 as c6, 
        ref_0.ttt as c7, 
        ref_0.xxxxxxxx as c8, 
        ref_0.ttt as c9, 
        ref_1.student_id4 as c10, 
        ref_1.student_id4 as c11, 
        ref_1.ttt as c12, 
        29 as c13, 
        ref_1.xxxxxxxx as c14, 
        ref_0.student_id4 as c15, 
        ref_1.xxxxxxxx as c16, 
        22 as c17, 
        ref_1.ttt as c18, 
        ref_1.xxxxxxxx as c19, 
        ref_0.xxxxxxxx as c20, 
        ref_1.xxxxxxxx as c21, 
        ref_0.student_id4 as c22, 
        ref_1.student_id4 as c23, 
        case when (ref_0.xxxxxxxx /
-- 105651997
 (select ttt from students3)
                ) 
            and (ref_0.xxxxxxxx >
-- 1233500732
 ref_0.ttt) then 60 else 60 end
           as c24, 
        ref_1.student_id4 as c25, 
        ref_1.student_id4 as c26, 
        ref_0.ttt as c27, 
        (select student_id4 from students3)
           as c28, 
        ref_1.xxxxxxxx as c29, 
        ref_0.xxxxxxxx as c30, 
        (select student_id4 from students3)
           as c31, 
        ref_1.student_id4 as c32, 
        ref_1.ttt as c33, 
        ref_1.student_id4 as c34, 
        ref_1.student_id4 as c35
      from 
        students3 as ref_0
          right join students3 as ref_1
          on (ref_1.xxxxxxxx <=
-- 736173702
 ref_0.xxxxxxxx)
      where ref_0.student_id4 OR
-- 1879760579
 ref_1.ttt) as subq_0
where VALUES
-- 1958832792
(
    subq_0.c9) |
-- 710012194
 subq_0.c9