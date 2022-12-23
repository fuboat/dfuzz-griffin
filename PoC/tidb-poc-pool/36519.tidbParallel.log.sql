select  
  ref_3.xxxxxxxx as c0, 
  subq_1.c3 as c1, 
  ref_3.student_id4 as c2, 
  (select ttt from students3)
     as c3, 
  ref_3.xxxxxxxx as c4, 
  ref_1.student_id as c5, 
  (select student_id4 from students3)
     as c6, 
  subq_1.c3 as c7, 
  ref_1.student_id3 as c8, 
  ref_3.ttt as c9, 
  subq_1.c1 as c10, 
  case when subq_1.c1 AND
-- 1842734373
 ref_3.xxxxxxxx then ref_1.student_id3 else ref_1.student_id3 end
     as c11
from 
  (select  
            ref_0.student_id3 as c0
          from 
            students as ref_0
          where null >
-- 484784786
 (select ttt from students3)
              ) as subq_0
      left join students as ref_1
        right join (select  
              ref_2.ttt as c0, 
              ref_2.student_id4 as c1, 
              ref_2.student_id4 as c2, 
              ref_2.xxxxxxxx as c3
            from 
              students3 as ref_2
            where ref_2.ttt <
-- 614650272
 ref_2.xxxxxxxx) as subq_1
        on (ref_1.student_id = subq_1.c1 )
      on (ref_1.student_id2 ||
-- 942232734
 subq_1.c3)
    inner join students3 as ref_3
    on (subq_1.c0 &&
-- 1052646493
 ref_3.ttt)
where VALUES
-- 1357953447
(
    subq_1.c3) ^
-- 1670325922
 ref_3.xxxxxxxx