select  
  nullif(subq_1.c2,
    ADDDATE
-- 1501579146
(
      subq_1.c3,
      subq_1.c5)) as c0, 
  subq_1.c0 as c1, 
  subq_1.c7 as c2, 
  subq_1.c0 as c3, 
  subq_1.c5 as c4, 
  WEEK
-- 1858023856
(
    null,
    subq_1.c3) as c5
from 
  (select  
        subq_0.c0 as c0, 
        ref_0.ttt as c1, 
        ref_0.ttt as c2, 
        ref_0.student_id4 as c3, 
        subq_0.c0 as c4, 
        subq_0.c5 as c5, 
        subq_0.c1 as c6, 
        ref_0.xxxxxxxx as c7
      from 
        students3 as ref_0
            right join students3 as ref_1
            on (EXISTS (
                select  
                    ref_1.xxxxxxxx as c0, 
                    ref_2.student_id as c1, 
                    ref_2.student_id as c2, 
                    ref_2.student_id3 as c3, 
                    ref_0.student_id4 as c4
                  from 
                    students as ref_2
                  where ref_2.student_id3 <>
-- 613692766
 null))
          left join (select  
                ref_3.ttt as c0, 
                ref_3.xxxxxxxx as c1, 
                ref_3.ttt as c2, 
                ref_3.ttt as c3, 
                ref_3.ttt as c4, 
                ref_3.xxxxxxxx as c5, 
                ref_3.xxxxxxxx as c6, 
                ref_3.xxxxxxxx as c7
              from 
                students3 as ref_3
              where ref_3.student_id4 >
-- 2094475427
 ref_3.xxxxxxxx) as subq_0
          on (ref_1.xxxxxxxx = subq_0.c1 )
      where ref_1.student_id4 <>
-- 613692766
 ref_0.xxxxxxxx) as subq_1
where case when ((subq_1.c4 &&
-- 1144680264
 subq_1.c6) 
        and (CEIL
-- 682198966
(
            subq_1.c1) XOR
-- 1065569095
 subq_1.c4)) 
      or (subq_1.c7 is NULL) then subq_1.c2 else subq_1.c2 end
     |
-- 1905674707
 VALUES
-- 1016084926
(
    subq_1.c1)