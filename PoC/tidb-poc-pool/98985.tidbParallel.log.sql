select  
  WEEK
-- 1721809036
(
    ref_0.student_id2,
    subq_0.c2) as c0
from 
  students as ref_0
      left join (select  
            ref_1.student_id4 as c0, 
            ref_1.student_id4 as c1, 
            ref_1.xxxxxxxx as c2, 
            ref_1.student_id4 as c3, 
            ref_2.student_id4 as c4
          from 
            students3 as ref_1
              inner join students3 as ref_2
              on (ref_1.student_id4 LIKE
-- 2112444871
 ref_2.ttt)
          where EXISTS (
            select  
                ref_3.student_id4 as c0
              from 
                students3 as ref_3
              where ref_3.xxxxxxxx ^
-- 1670472774
 ref_3.ttt)) as subq_0
      on (subq_0.c4 >
-- 961671582
 subq_0.c2)
    right join students3 as ref_4
    on (ref_0.student_id2 = ref_4.student_id4 )
where (VALUES
-- 651584392
(
      ref_4.student_id4) *
-- 1540231841
 (select ttt from students3)
      ) 
  or (subq_0.c2 &&
-- 1980804697
 ref_4.xxxxxxxx)