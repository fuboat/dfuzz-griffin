select  
  (select student_id3 from students)
     as c0, 
  ref_1.xxxxxxxx as c1, 
  subq_0.c2 as c2, 
  ref_3.student_id4 as c3, 
  coalesce(subq_0.c4,
    subq_0.c4) as c4, 
  case when ref_3.student_id4 *
-- 150122846
 ref_3.ttt then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
     as c5, 
  JSON_KEYS
-- 71061648
(
    ref_3.ttt,
    ref_3.student_id4) as c6, 
  ref_0.student_id as c7, 
  subq_0.c0 as c8
from 
  students as ref_0
      left join students3 as ref_1
      on (null !=
-- 1315634022
 ref_1.xxxxxxxx)
    inner join (select  
            ref_2.student_id4 as c0, 
            ref_2.xxxxxxxx as c1, 
            ref_2.ttt as c2, 
            (select ttt from students3)
               as c3, 
            ref_2.student_id4 as c4
          from 
            students3 as ref_2
          where (ref_2.student_id4 MOD
-- 2009726312
 ref_2.xxxxxxxx) 
            and ((select student_id4 from students3)
                 is not NULL)) as subq_0
      inner join students3 as ref_3
      on (subq_0.c0 LIKE
-- 655495367
 subq_0.c1)
    on (ref_0.student_id2 = subq_0.c0 )
where (ref_1.student_id4 OR
-- 309198987
 ref_3.xxxxxxxx) 
  and (VALUES
-- 925357509
(
      ref_3.ttt) <=
-- 776532036
 ref_1.xxxxxxxx)