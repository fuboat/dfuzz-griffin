select  
  subq_1.c15 as c0
from 
  (select  
        subq_0.c3 as c0, 
        subq_0.c2 as c1, 
        case when EXISTS (
            select  
                ref_1.xxxxxxxx as c0
              from 
                students3 as ref_1
              where ref_1.xxxxxxxx >
-- 1130939519
 subq_0.c2) then 9 else 9 end
           as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        subq_0.c3 as c5, 
        subq_0.c2 as c6, 
        subq_0.c4 as c7, 
        subq_0.c1 as c8, 
        subq_0.c2 as c9, 
        subq_0.c2 as c10, 
        subq_0.c2 as c11, 
        subq_0.c1 as c12, 
        37 as c13, 
        subq_0.c3 as c14, 
        subq_0.c4 as c15, 
        subq_0.c4 as c16, 
        subq_0.c3 as c17, 
        subq_0.c1 as c18
      from 
        (select  
              ref_0.student_id3 as c0, 
              ref_0.student_id as c1, 
              (select xxxxxxxx from students3)
                 as c2, 
              79 as c3, 
              ref_0.student_id2 as c4
            from 
              students as ref_0
            where 28 &
-- 930077081
 (select xxxxxxxx from students3)
                ) as subq_0
      where subq_0.c2 |
-- 149855746
 (select ttt from students3)
          ) as subq_1
where null &&
-- 1519595366
 nullif(case when 39 is NULL then coalesce(null,
        null) else coalesce(null,
        null) end
      ,
    case when st_multilinestringfromwkb
-- 713949699
(
          nullif(null,
            null),
          subq_1.c3) =
-- 1879022150
 subq_1.c9 then null else null end
      )