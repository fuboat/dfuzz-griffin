select  
  subq_1.c16 as c0
from 
  (select  
          subq_0.c0 as c0, 
          subq_0.c0 as c1, 
          subq_0.c2 as c2, 
          subq_0.c1 as c3, 
          subq_0.c0 as c4, 
          subq_0.c0 as c5, 
          subq_0.c0 as c6, 
          subq_0.c2 as c7, 
          subq_0.c0 as c8, 
          subq_0.c0 as c9, 
          subq_0.c0 as c10, 
          subq_0.c0 as c11, 
          subq_0.c2 as c12, 
          subq_0.c1 as c13, 
          subq_0.c1 as c14, 
          subq_0.c2 as c15, 
          subq_0.c1 as c16, 
          subq_0.c2 as c17, 
          subq_0.c1 as c18, 
          subq_0.c1 as c19, 
          subq_0.c0 as c20, 
          subq_0.c1 as c21
        from 
          (select  
                ref_0.xxxxxxxx as c0, 
                ref_0.ttt as c1, 
                ref_0.ttt as c2
              from 
                students3 as ref_0
              where 46 %
-- 292588449
 ref_0.student_id4) as subq_0
        where null ||
-- 517787628
 subq_0.c2) as subq_1
    left join (select  
          ref_1.ttt as c0, 
          ref_1.ttt as c1
        from 
          students3 as ref_1
        where ref_1.xxxxxxxx is NULL) as subq_2
    on ((subq_2.c0 is NULL) 
        or (96 /
-- 133345209
 subq_1.c2))
where cos
-- 116863143
(
    subq_1.c14) &&
-- 764111707
 case when ((((select student_id4 from students3)
               MOD
-- 958635244
 subq_1.c1) 
          or (subq_2.c0 is NULL)) 
        and ((select student_id4 from students3)
             |
-- 107613305
 (select student_id from students)
            )) 
      and (subq_1.c13 <
-- 1492817714
 subq_1.c20) then case when (coalesce(30,
            52) <=
-- 964633789
 null) 
        and (subq_1.c6 <=
-- 71707900
 66) then VALUES
-- 2136559708
(
        subq_1.c1) else VALUES
-- 2136559708
(
        subq_1.c1) end
       else case when (coalesce(30,
            52) <=
-- 964633789
 null) 
        and (subq_1.c6 <=
-- 71707900
 66) then VALUES
-- 2136559708
(
        subq_1.c1) else VALUES
-- 2136559708
(
        subq_1.c1) end
       end
    