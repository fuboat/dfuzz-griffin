select  
  ref_2.student_id as c0, 
  case when ((ref_2.student_id3 <
-- 740759355
 ref_0.xxxxxxxx) 
        or (ref_1.student_id2 is not NULL)) 
      or (ref_0.student_id4 is not NULL) then subq_0.c0 else subq_0.c0 end
     as c1, 
  ref_2.student_id2 as c2, 
  (select student_id4 from students3)
     as c3
from 
  students3 as ref_0
    right join students as ref_1
        inner join students as ref_2
        on (ref_1.student_id ^
-- 1280631491
 ref_1.student_id2)
      left join (select  
            ref_3.student_id3 as c0, 
            ref_3.student_id2 as c1, 
            ref_3.student_id3 as c2
          from 
            students as ref_3
          where ref_3.student_id3 is NULL) as subq_0
      on (ref_1.student_id2 &&
-- 221558440
 null)
    on (ref_0.ttt /
-- 653468858
 ref_0.xxxxxxxx)
where VALUES
-- 1851329519
(
    ref_0.xxxxxxxx) <>
-- 1472713773
 case when ref_0.ttt LIKE
-- 669908538
 ref_0.ttt then subq_0.c0 else subq_0.c0 end
    