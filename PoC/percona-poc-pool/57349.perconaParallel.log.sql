select  
  subq_1.c2 as c0, 
  subq_1.c1 as c1, 
  subq_1.c6 as c2
from 
  (select  
        subq_0.c1 as c0, 
        42 as c1, 
        subq_0.c0 as c2, 
        subq_0.c1 as c3, 
        subq_0.c1 as c4, 
        ST_PointN
-- 1696394334
(
          coalesce((select ttt from students3)
              ,
            null),
          case when EXISTS (
              select  
                  ref_1.student_id3 as c0, 
                  subq_0.c1 as c1, 
                  ref_1.student_id as c2
                from 
                  students as ref_1
                where (select ttt from students3)
                     <=
-- 1692234663
 null) then null else null end
            ) as c5, 
        case when (1=1) then subq_0.c0 else subq_0.c0 end
           as c6, 
        subq_0.c1 as c7
      from 
        (select  
              ref_0.student_id2 as c0, 
              (select student_id2 from students)
                 as c1
            from 
              students as ref_0
            where ref_0.student_id3 &&
-- 203564696
 ref_0.student_id3) as subq_0
      where ((1=1)) 
        or (subq_0.c1 |
-- 1797655132
 (select xxxxxxxx from students3)
            )) as subq_1
where (1=1)