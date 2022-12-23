select  
  subq_0.c1 as c0, 
  ref_1.ttt as c1, 
  ref_1.student_id4 as c2, 
  subq_0.c2 as c3, 
  case when ref_1.ttt /
-- 1153959982
 subq_0.c0 then subq_0.c2 else subq_0.c2 end
     as c4, 
  subq_0.c0 as c5, 
  subq_0.c3 as c6, 
  ref_1.ttt as c7, 
  subq_0.c3 as c8, 
  CHAR_LENGTH
-- 323852028
(
    null) as c9, 
  subq_0.c0 as c10, 
  subq_0.c3 as c11
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.ttt as c2, 
          ref_0.xxxxxxxx as c3
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx LIKE
-- 1779201315
 ref_0.ttt) as subq_0
    right join students3 as ref_1
    on (ref_1.ttt !=
-- 1478295982
 subq_0.c2)
where (ref_1.ttt *
-- 908654820
 case when case when 81 is NULL then subq_0.c3 else subq_0.c3 end
           &
-- 1540231841
 subq_0.c1 then case when subq_0.c0 %
-- 597934441
 ref_1.xxxxxxxx then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
         else case when subq_0.c0 %
-- 597934441
 ref_1.xxxxxxxx then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
         end
      ) 
  and ((((select student_id4 from students3)
           |
-- 1156819037
 subq_0.c0) 
      and (subq_0.c0 MOD
-- 1121513477
 VALUES
-- 520235076
(
          subq_0.c0))) 
    or (subq_0.c0 <>
-- 1364109890
 ref_1.ttt))