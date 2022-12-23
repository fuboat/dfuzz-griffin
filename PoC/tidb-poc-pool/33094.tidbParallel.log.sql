select  
  subq_0.c0 as c0, 
  subq_1.c0 as c1, 
  subq_1.c0 as c2, 
  subq_0.c0 as c3, 
  subq_1.c0 as c4, 
  subq_0.c1 as c5
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.student_id4 as c1, 
          (select student_id4 from students3)
             as c2
        from 
          students3 as ref_0
        where ref_0.ttt %
-- 139863078
 61) as subq_0
    left join (select  
          ref_1.xxxxxxxx as c0
        from 
          students3 as ref_1
        where ref_1.xxxxxxxx &&
-- 1645722402
 ref_1.ttt) as subq_1
    on ((subq_1.c0 is not NULL) 
        or (12 <
-- 1053713271
 subq_0.c0))
where CONCAT
-- 1226818961
(
    subq_1.c0,
    case when subq_0.c0 <
-- 1333726965
 coalesce(null,
          (select ttt from students3)
            ) then coalesce(VALUES
-- 1004152226
(
          subq_1.c0),
        null) else coalesce(VALUES
-- 1004152226
(
          subq_1.c0),
        null) end
      ) >=
-- 78804478
 subq_1.c0