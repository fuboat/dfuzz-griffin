select  
  case when case when (1<>1) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         |
-- 1011758180
 subq_1.c3 then subq_1.c2 else subq_1.c2 end
     as c0
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c0 as c1, 
        subq_0.c1 as c2, 
        subq_0.c3 as c3, 
        case when EXISTS (
            select  
                subq_0.c2 as c0, 
                ref_1.xxxxxxxx as c1
              from 
                students3 as ref_1
              where subq_0.c2 MOD
-- 2079541642
 subq_0.c1) then 74 else 74 end
           as c4
      from 
        (select  
              (select student_id from students)
                 as c0, 
              (select student_id2 from students)
                 as c1, 
              (select xxxxxxxx from students3)
                 as c2, 
              ref_0.ttt as c3
            from 
              students3 as ref_0
            where (select ttt from students3)
                 OR
-- 68514333
 ref_0.xxxxxxxx) as subq_0
      where subq_0.c2 %
-- 1584309621
 subq_0.c1) as subq_1
where subq_1.c3 !=
-- 781870863
 ST_GeometryCollectionFromWKB
-- 657457049
(
    (select xxxxxxxx from students3)
      ,
    subq_1.c3)