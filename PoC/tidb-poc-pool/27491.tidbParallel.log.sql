select  
  subq_0.c19 as c0, 
  ref_1.xxxxxxxx as c1, 
  subq_0.c14 as c2, 
  2 as c3, 
  subq_0.c0 as c4, 
  ref_1.xxxxxxxx as c5, 
  LOWER
-- 1492586311
(
    subq_0.c10) as c6, 
  ref_1.ttt as c7, 
  subq_0.c10 as c8, 
  ref_1.xxxxxxxx as c9, 
  subq_0.c18 as c10, 
  subq_0.c15 as c11, 
  ref_1.ttt as c12, 
  INET_NTOA
-- 2063762111
(
    subq_0.c23) as c13, 
  subq_0.c21 as c14, 
  ref_1.ttt as c15, 
  subq_0.c9 as c16, 
  coalesce(subq_0.c2,
    (select student_id4 from students3)
      ) as c17, 
  subq_0.c21 as c18, 
  subq_0.c18 as c19
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.ttt as c1, 
          ref_0.student_id4 as c2, 
          ref_0.student_id4 as c3, 
          ref_0.ttt as c4, 
          ref_0.ttt as c5, 
          ref_0.xxxxxxxx as c6, 
          ref_0.xxxxxxxx as c7, 
          ref_0.xxxxxxxx as c8, 
          ref_0.xxxxxxxx as c9, 
          ref_0.xxxxxxxx as c10, 
          ref_0.student_id4 as c11, 
          ref_0.ttt as c12, 
          ref_0.xxxxxxxx as c13, 
          ref_0.ttt as c14, 
          ref_0.ttt as c15, 
          ref_0.xxxxxxxx as c16, 
          ref_0.xxxxxxxx as c17, 
          ref_0.xxxxxxxx as c18, 
          ref_0.ttt as c19, 
          38 as c20, 
          ref_0.xxxxxxxx as c21, 
          (select student_id4 from students3)
             as c22, 
          ref_0.ttt as c23
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx OR
-- 126107205
 ref_0.xxxxxxxx) as subq_0
    right join students3 as ref_1
    on (subq_0.c17 = ref_1.xxxxxxxx )
where (subq_0.c17 >=
-- 739273303
 null) 
  or (((subq_0.c2 ||
-- 733327814
 ref_1.ttt) 
      or (subq_0.c22 is NULL)) 
    and (subq_0.c12 ||
-- 1502781486
 VALUES
-- 6555366
(
        subq_0.c6)))