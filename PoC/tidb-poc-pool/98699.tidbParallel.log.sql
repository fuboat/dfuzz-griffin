select  
  case when (subq_0.c14 AND
-- 1974806403
 subq_0.c13) 
      or ((subq_0.c7 |
-- 1338299904
 subq_0.c13) 
        or (((ref_1.student_id4 AND
-- 31308902
 subq_0.c24) 
            and (subq_0.c22 &
-- 1918502651
 subq_0.c5)) 
          and ((subq_0.c12 *
-- 1631518149
 subq_0.c21) 
            or (ref_2.ttt %
-- 1059961393
 subq_0.c11)))) then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
     as c0, 
  subq_0.c16 as c1, 
  ref_1.ttt as c2, 
  subq_0.c17 as c3
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.student_id4 as c1, 
            ref_0.xxxxxxxx as c2, 
            ref_0.ttt as c3, 
            ref_0.ttt as c4, 
            ref_0.student_id4 as c5, 
            ref_0.ttt as c6, 
            ref_0.ttt as c7, 
            ref_0.student_id4 as c8, 
            ref_0.ttt as c9, 
            ref_0.student_id4 as c10, 
            ref_0.ttt as c11, 
            ref_0.ttt as c12, 
            ref_0.student_id4 as c13, 
            ref_0.xxxxxxxx as c14, 
            (select ttt from students3)
               as c15, 
            ref_0.ttt as c16, 
            ref_0.xxxxxxxx as c17, 
            ref_0.ttt as c18, 
            ref_0.ttt as c19, 
            95 as c20, 
            ref_0.xxxxxxxx as c21, 
            ref_0.student_id4 as c22, 
            ref_0.ttt as c23, 
            ref_0.xxxxxxxx as c24
          from 
            students3 as ref_0
          where ref_0.student_id4 <>
-- 588219756
 null) as subq_0
      left join students3 as ref_1
      on (subq_0.c23 %
-- 608413784
 subq_0.c21)
    inner join students3 as ref_2
    on ((1=1))
where case when ref_1.xxxxxxxx is NULL then VALUES
-- 311524657
(
      subq_0.c14) else VALUES
-- 311524657
(
      subq_0.c14) end
     ^
-- 1204462951
 subq_0.c11