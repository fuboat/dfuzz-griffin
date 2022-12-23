select  
  (select student_id4 from students3)
     as c0, 
  subq_1.c4 as c1
from 
  (select  
        ST_PointFromWKB
-- 1434276647
(
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  10 as c1, 
                  ref_1.student_id as c2, 
                  ref_1.student_id2 as c3
                from 
                  students as ref_1
                where subq_0.c1 <
-- 1853025655
 null) then null else null end
            ,
          (select ttt from students3)
            ) as c0, 
        subq_0.c0 as c1, 
        subq_0.c1 as c2, 
        (select student_id4 from students3)
           as c3, 
        (select student_id2 from students)
           as c4
      from 
        (select  
              (select xxxxxxxx from students3)
                 as c0, 
              (select student_id2 from students)
                 as c1
            from 
              students as ref_0
            where (select xxxxxxxx from students3)
                 ^
-- 2139087815
 null) as subq_0
      where subq_0.c1 is NULL) as subq_1
where subq_1.c3 is not NULL