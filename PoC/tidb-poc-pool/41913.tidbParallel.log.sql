select  
  ref_0.student_id4 as c0, 
  subq_1.c1 as c1, 
  subq_1.c8 as c2, 
  (select student_id3 from students)
     as c3, 
  ref_0.student_id4 as c4
from 
  students3 as ref_0
    inner join (select  
            ref_1.ttt as c0
          from 
            students3 as ref_1
          where ref_1.ttt <=
-- 745425661
 (select ttt from students3)
              ) as subq_0
      right join (select  
            ref_2.ttt as c0, 
            38 as c1, 
            ref_2.ttt as c2, 
            ref_2.xxxxxxxx as c3, 
            ref_2.student_id4 as c4, 
            ref_2.student_id4 as c5, 
            ref_2.ttt as c6, 
            ref_2.ttt as c7, 
            ref_2.student_id4 as c8, 
            ref_2.student_id4 as c9, 
            (select student_id4 from students3)
               as c10, 
            49 as c11, 
            ref_2.student_id4 as c12, 
            ref_2.student_id4 as c13
          from 
            students3 as ref_2
          where ref_2.ttt &
-- 939819582
 ref_2.ttt) as subq_1
      on (subq_0.c0 = subq_1.c0 )
    on (subq_1.c11 <
-- 740759355
 nullif(subq_1.c3,
          ref_0.xxxxxxxx))
where (subq_1.c1 *
-- 150122846
 subq_1.c2) 
  or (ref_0.xxxxxxxx <
-- 1450573622
 VALUES
-- 1791559189
(
      subq_1.c4))