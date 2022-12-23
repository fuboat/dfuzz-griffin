select  
  ref_4.student_id3 as c0, 
  37 as c1, 
  ref_4.student_id as c2, 
  ref_0.xxxxxxxx as c3, 
  ref_3.xxxxxxxx as c4, 
  ref_2.student_id4 as c5, 
  ref_0.xxxxxxxx as c6, 
  (select student_id4 from students3)
     as c7, 
  ref_0.student_id4 as c8, 
  case when ref_0.xxxxxxxx is not NULL then ref_1.student_id3 else ref_1.student_id3 end
     as c9
from 
  students3 as ref_0
      right join students as ref_1
          right join students3 as ref_2
          on (ref_2.xxxxxxxx |
-- 638610391
 ref_2.ttt)
        left join students3 as ref_3
        on (ref_3.xxxxxxxx &&
-- 1052646493
 ref_3.student_id4)
      on (ref_2.ttt /
-- 1475160574
 ref_1.student_id2)
    inner join students as ref_4
    on ((1<>1))
where (((1=1)) 
    or (ref_1.student_id3 OR
-- 239306466
 VALUES
-- 110826703
(
        ref_1.student_id3))) 
  or (((select student_id4 from students3)
         !=
-- 1323524
 ref_2.ttt) 
    or ((ref_0.ttt ||
-- 491944264
 null) 
      and (ref_4.student_id3 %
-- 2093428923
 case when ref_4.student_id2 LIKE
-- 1612595853
 ref_0.ttt then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
          )))