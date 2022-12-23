select  
  ref_1.student_id4 as c0, 
  subq_0.c2 as c1, 
  ref_1.xxxxxxxx as c2, 
  ref_1.student_id4 as c3, 
  ref_1.student_id4 as c4, 
  subq_0.c2 as c5, 
  (select student_id4 from students3)
     as c6
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id2 as c3
        from 
          students as ref_0
        where ref_0.student_id3 <=
-- 1483200960
 null) as subq_0
    left join students3 as ref_1
    on (ref_1.ttt &
-- 1378008842
 subq_0.c3)
where (VALUES
-- 496286015
(
      ref_1.ttt) <=
-- 1571049917
 ref_1.xxxxxxxx) 
  and ((ref_1.xxxxxxxx MOD
-- 1201501548
 null) 
    or ((decode
-- 951420003
(
          ref_1.xxxxxxxx,
          ref_1.xxxxxxxx) XOR
-- 1720746506
 subq_0.c2) 
      and (subq_0.c0 !=
-- 1633066900
 ref_1.xxxxxxxx)))