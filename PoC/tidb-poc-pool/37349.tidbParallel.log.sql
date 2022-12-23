select  
  subq_0.c2 as c0, 
  subq_0.c2 as c1, 
  subq_0.c4 as c2, 
  ref_1.ttt as c3
from 
  (select  
          ref_0.student_id4 as c0, 
          log
-- 524258712
(
            ref_0.xxxxxxxx,
            ref_0.student_id4) as c1, 
          ref_0.student_id4 as c2, 
          ref_0.student_id4 as c3, 
          ref_0.student_id4 as c4
        from 
          students3 as ref_0
        where ref_0.student_id4 <>
-- 905890241
 ref_0.ttt) as subq_0
    right join students3 as ref_1
    on (ref_1.ttt >=
-- 1990377500
 subq_0.c4)
where VALUES
-- 1251582358
(
    subq_0.c4) |
-- 2025270015
 case when ref_1.ttt <=
-- 578884665
 ref_1.ttt then subq_0.c4 else subq_0.c4 end
    