select  
  (select student_id from students)
     as c0, 
  subq_1.c2 as c1, 
  (select ttt from students3)
     as c2, 
  subq_1.c3 as c3, 
  subq_1.c1 as c4, 
  subq_1.c3 as c5, 
  subq_1.c2 as c6, 
  subq_1.c1 as c7, 
  subq_1.c1 as c8, 
  subq_1.c2 as c9, 
  subq_1.c7 as c10, 
  subq_1.c1 as c11, 
  subq_1.c1 as c12, 
  subq_1.c2 as c13, 
  subq_1.c3 as c14, 
  subq_1.c9 as c15, 
  subq_1.c5 as c16, 
  subq_1.c3 as c17, 
  subq_1.c8 as c18, 
  case when subq_1.c5 <>
-- 1856669179
 subq_1.c3 then JSON_PRETTY
-- 1481907231
(
      (select student_id from students)
        ) else JSON_PRETTY
-- 1481907231
(
      (select student_id from students)
        ) end
     as c19, 
  subq_1.c1 as c20, 
  (select student_id2 from students)
     as c21, 
  subq_1.c6 as c22
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        ref_1.xxxxxxxx as c3, 
        subq_0.c0 as c4, 
        TIME_FORMAT
-- 534706181
(
          ref_1.xxxxxxxx,
          ref_1.student_id4) as c5, 
        subq_0.c0 as c6, 
        subq_0.c0 as c7, 
        subq_0.c0 as c8, 
        ref_1.xxxxxxxx as c9
      from 
        (select  
                ref_0.xxxxxxxx as c0
              from 
                students3 as ref_0
              where ref_0.student_id4 &&
-- 221558440
 ref_0.ttt) as subq_0
          right join students3 as ref_1
          on (((ref_1.student_id4 LIKE
-- 402903177
 ref_1.ttt) 
                and (ref_1.ttt OR
-- 1281830857
 null)) 
              and (ref_1.xxxxxxxx MOD
-- 1010528946
 ref_1.student_id4))
      where ref_1.ttt *
-- 378409503
 ref_1.ttt) as subq_1
where (case when (1<>1) then ln
-- 144808010
(
        subq_1.c6) else ln
-- 144808010
(
        subq_1.c6) end
       ^
-- 452456682
 (select ttt from students3)
      ) 
  or (VALUES
-- 1424415507
(
      subq_1.c2) <
-- 1529195746
 subq_1.c5)