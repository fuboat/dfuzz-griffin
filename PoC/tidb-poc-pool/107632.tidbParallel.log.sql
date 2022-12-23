select  
  ref_0.xxxxxxxx as c0, 
  ref_0.ttt as c1, 
  case when ref_0.xxxxxxxx <>
-- 1469262009
 subq_0.c0 then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
     as c2, 
  subq_0.c0 as c3, 
  ref_0.ttt as c4, 
  nullif(ref_0.student_id4,
    subq_0.c1) as c5, 
  37 as c6, 
  INSTR
-- 233614511
(
    ref_0.ttt,
    subq_0.c1) as c7, 
  subq_0.c1 as c8, 
  ref_0.student_id4 as c9, 
  ref_0.xxxxxxxx as c10, 
  32 as c11, 
  ref_0.student_id4 as c12, 
  ref_0.student_id4 as c13, 
  subq_0.c0 as c14, 
  subq_0.c1 as c15, 
  subq_0.c1 as c16, 
  subq_0.c1 as c17
from 
  students3 as ref_0
    right join (select  
          ref_1.student_id4 as c0, 
          ref_1.student_id4 as c1
        from 
          students3 as ref_1
        where ref_1.xxxxxxxx %
-- 572660336
 ref_1.student_id4) as subq_0
    on (subq_0.c1 XOR
-- 1001089438
 ref_0.student_id4)
where COALESCE
-- 245240853
(
    subq_0.c1,
    subq_0.c0) XOR
-- 993967637
 case when ref_0.xxxxxxxx <
-- 87755422
 RIGHT
-- 298965069
(
        ref_0.xxxxxxxx,
        (select xxxxxxxx from students3)
          ) then VALUES
-- 1778818446
(
      ref_0.ttt) else VALUES
-- 1778818446
(
      ref_0.ttt) end
    