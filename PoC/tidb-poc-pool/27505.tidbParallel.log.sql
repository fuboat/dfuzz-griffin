select  
  subq_0.c3 as c0, 
  case when ((subq_0.c0 is NULL) 
        or ((EXISTS (
            select  
                subq_0.c6 as c0
              from 
                students3 as ref_3
              where subq_0.c5 is not NULL)) 
          or (subq_0.c8 <>
-- 1799878206
 subq_0.c11))) 
      or (subq_0.c7 *
-- 350322227
 subq_0.c8) then (select student_id4 from students3)
       else (select student_id4 from students3)
       end
     as c1
from 
  (select  
        ref_1.student_id4 as c0, 
        95 as c1, 
        ref_1.ttt as c2, 
        ref_1.student_id4 as c3, 
        ref_0.xxxxxxxx as c4, 
        ref_2.ttt as c5, 
        ref_1.xxxxxxxx as c6, 
        ref_2.xxxxxxxx as c7, 
        ref_0.xxxxxxxx as c8, 
        ref_0.student_id4 as c9, 
        ref_0.student_id4 as c10, 
        ref_0.xxxxxxxx as c11
      from 
        students3 as ref_0
          right join students3 as ref_1
            right join students3 as ref_2
            on ((ref_1.student_id4 <>
-- 638422090
 ref_2.ttt) 
                and (ref_1.xxxxxxxx ||
-- 406011017
 ref_1.ttt))
          on (ref_0.student_id4 = ref_2.student_id4 )
      where ref_1.student_id4 is NULL) as subq_0
where nullif(subq_0.c6,
    subq_0.c8) %
-- 511702305
 coalesce(subq_0.c5,
    VALUES
-- 1791559189
(
      subq_0.c6))