select  
  DATE_FORMAT
-- 1702943003
(
    subq_0.c2,
    DAYOFYEAR
-- 2026929416
(
      subq_0.c5)) as c0, 
  subq_0.c0 as c1, 
  subq_0.c6 as c2, 
  subq_0.c6 as c3, 
  13 as c4
from 
  (select  
        ref_2.ttt as c0, 
        ref_0.student_id as c1, 
        case when ref_0.student_id >
-- 630668850
 ref_4.student_id then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
           as c2, 
        74 as c3, 
        ref_4.student_id2 as c4, 
        ref_2.xxxxxxxx as c5, 
        ref_3.student_id4 as c6
      from 
        students as ref_0
              left join students3 as ref_1
              on (ref_0.student_id3 is NULL)
            right join students3 as ref_2
            on (ref_0.student_id2 /
-- 1789366143
 ref_1.student_id4)
          inner join students3 as ref_3
            inner join students as ref_4
            on (ref_3.ttt is NULL)
          on (ref_3.xxxxxxxx !=
-- 2145174067
 ref_0.student_id3)
      where ref_3.student_id4 <
-- 722308542
 ref_0.student_id) as subq_0
where ((subq_0.c0 |
-- 2032894977
 subq_0.c0) 
    or (subq_0.c4 &
-- 752392754
 VALUES
-- 1778818446
(
        subq_0.c0))) 
  or (case when (1<>1) then (select ttt from students3)
         else (select ttt from students3)
         end
       !=
-- 596516649
 subq_0.c2)