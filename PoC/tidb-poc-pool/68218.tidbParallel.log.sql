select  
  subq_0.c1 as c0, 
  subq_0.c2 as c1, 
  subq_0.c0 as c2
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_3.xxxxxxxx as c1, 
        ref_1.student_id2 as c2
      from 
        students3 as ref_0
            right join students as ref_1
            on (ref_0.student_id4 |
-- 1392740049
 ref_0.xxxxxxxx)
          inner join students as ref_2
            right join students3 as ref_3
            on (ref_2.student_id3 = ref_3.student_id4 )
          on (ref_0.xxxxxxxx |
-- 151519934
 ref_3.ttt)
      where ref_0.student_id4 is not NULL) as subq_0
where TIME_FORMAT
-- 1202640845
(
    subq_0.c1,
    subq_0.c1) %
-- 511702305
 nullif(null,
    case when ((subq_0.c0 ^
-- 1204462951
 null) 
          or (subq_0.c1 >=
-- 1034514500
 null)) 
        or ((((select student_id4 from students3)
                 is NULL) 
            or ((1=1))) 
          and ((1=1))) then case when null =
-- 1070575321
 VALUES
-- 1778818446
(
            subq_0.c0) then (select ttt from students3)
           else (select ttt from students3)
           end
         else case when null =
-- 1070575321
 VALUES
-- 1778818446
(
            subq_0.c0) then (select ttt from students3)
           else (select ttt from students3)
           end
         end
      )