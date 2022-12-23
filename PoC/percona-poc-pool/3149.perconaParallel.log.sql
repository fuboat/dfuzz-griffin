select  
  41 as c0
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        39 as c5, 
        subq_0.c0 as c6, 
        case when subq_0.c0 is NULL then subq_0.c0 else subq_0.c0 end
           as c7, 
        subq_0.c0 as c8, 
        subq_0.c0 as c9, 
        subq_0.c0 as c10, 
        subq_0.c0 as c11, 
        subq_0.c0 as c12, 
        subq_0.c0 as c13, 
        subq_0.c0 as c14, 
        subq_0.c0 as c15, 
        subq_0.c0 as c16, 
        (select student_id4 from students3)
           as c17, 
        subq_0.c0 as c18, 
        subq_0.c0 as c19, 
        subq_0.c0 as c20, 
        subq_0.c0 as c21, 
        subq_0.c0 as c22, 
        subq_0.c0 as c23, 
        subq_0.c0 as c24, 
        ST_NumGeometries
-- 737981132
(
          case when (EXISTS (
                select  
                    subq_0.c0 as c0, 
                    ref_1.xxxxxxxx as c1, 
                    subq_0.c0 as c2, 
                    ref_1.ttt as c3, 
                    ref_1.xxxxxxxx as c4, 
                    subq_0.c0 as c5, 
                    ref_1.ttt as c6, 
                    subq_0.c0 as c7
                  from 
                    students3 as ref_1
                  where (1<>1))) 
              or ((1=1)) then 97 else 97 end
            ) as c25, 
        subq_0.c0 as c26, 
        (select student_id from students)
           as c27, 
        subq_0.c0 as c28
      from 
        (select  
              (select xxxxxxxx from students3)
                 as c0
            from 
              students as ref_0
            where (1=1)) as subq_0
      where subq_0.c0 is not NULL) as subq_1
where subq_1.c3 is not NULL