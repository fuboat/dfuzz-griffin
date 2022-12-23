select  
  subq_1.c11 as c0, 
  (select student_id4 from students3)
     as c1, 
  41 as c2
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        subq_0.c0 as c3, 
        7 as c4, 
        69 as c5, 
        subq_0.c0 as c6, 
        ST_Overlaps
-- 1726299954
(
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_1.student_id3 as c1, 
                  subq_0.c0 as c2, 
                  ref_1.student_id3 as c3, 
                  subq_0.c0 as c4, 
                  subq_0.c0 as c5, 
                  subq_0.c0 as c6, 
                  ref_1.student_id as c7, 
                  subq_0.c0 as c8
                from 
                  students as ref_1
                where (1=1)) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ,
          ST_MultiLineStringFromWKB
-- 1339926056
(
            (select xxxxxxxx from students3)
              ,
            (select xxxxxxxx from students3)
              )) as c7, 
        subq_0.c0 as c8, 
        subq_0.c0 as c9, 
        subq_0.c0 as c10, 
        (select student_id2 from students)
           as c11, 
        subq_0.c0 as c12
      from 
        (select  
              (select student_id4 from students3)
                 as c0
            from 
              students3 as ref_0
            where ref_0.student_id4 is not NULL) as subq_0
      where subq_0.c0 is NULL) as subq_1
where (select student_id2 from students)
     is NULL