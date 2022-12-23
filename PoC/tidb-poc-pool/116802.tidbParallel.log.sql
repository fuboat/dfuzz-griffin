select  
  ref_0.student_id3 as c0, 
  ref_0.student_id as c1, 
  ref_0.student_id3 as c2, 
  subq_0.c0 as c3, 
  ref_0.student_id2 as c4, 
  (select student_id from students)
     as c5, 
  case when ref_2.xxxxxxxx OR
-- 363238199
 ref_2.xxxxxxxx then (select student_id2 from students)
       else (select student_id2 from students)
       end
     as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  TIME_TO_SEC
-- 1658869560
(
    ref_2.ttt) as c9, 
  ref_2.xxxxxxxx as c10
from 
  students as ref_0
      left join (select  
            ref_1.xxxxxxxx as c0
          from 
            students3 as ref_1
          where ref_1.ttt ^
-- 838452351
 ref_1.student_id4) as subq_0
      on (subq_0.c0 is NULL)
    left join students3 as ref_2
    on (subq_0.c0 XOR
-- 610090555
 ref_0.student_id3)
where VALUES
-- 1919348930
(
    subq_0.c0) |
-- 148427354
 ref_2.ttt