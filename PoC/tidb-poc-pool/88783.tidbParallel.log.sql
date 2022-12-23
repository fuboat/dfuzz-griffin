select  
  subq_0.c8 as c0, 
  case when (subq_0.c11 MOD
-- 955982431
 subq_0.c3) 
      and (subq_0.c0 XOR
-- 1287087586
 subq_0.c1) then subq_0.c11 else subq_0.c11 end
     as c1
from 
  (select  
        case when EXISTS (
            select  
                ref_1.ttt as c0, 
                (select student_id4 from students3)
                   as c1, 
                ref_1.ttt as c2, 
                ref_2.student_id2 as c3, 
                ref_2.student_id as c4, 
                ref_0.ttt as c5
              from 
                students as ref_2
              where ref_2.student_id is not NULL) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
           as c0, 
        ref_0.ttt as c1, 
        ref_1.student_id4 as c2, 
        ref_1.ttt as c3, 
        ref_0.xxxxxxxx as c4, 
        ref_1.xxxxxxxx as c5, 
        ref_0.student_id4 as c6, 
        ref_0.student_id4 as c7, 
        ref_0.student_id4 as c8, 
        ref_1.student_id4 as c9, 
        ref_1.xxxxxxxx as c10, 
        ref_1.xxxxxxxx as c11, 
        ref_1.student_id4 as c12, 
        ref_0.xxxxxxxx as c13
      from 
        students3 as ref_0
          left join students3 as ref_1
          on (ref_1.ttt is NULL)
      where ref_1.student_id4 is NULL) as subq_0
where subq_0.c11 MOD
-- 955982431
 VALUES
-- 1960985290
(
    subq_0.c9)