select  
  subq_1.c6 as c0, 
  subq_1.c20 as c1, 
  subq_1.c7 as c2
from 
  (select  
        (select xxxxxxxx from students3)
           as c0, 
        subq_0.c0 as c1, 
        subq_0.c1 as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        subq_0.c0 as c5, 
        subq_0.c1 as c6, 
        (select student_id3 from students)
           as c7, 
        subq_0.c1 as c8, 
        case when EXISTS (
            select  
                ref_2.student_id4 as c0, 
                subq_0.c0 as c1, 
                subq_0.c0 as c2, 
                ref_2.xxxxxxxx as c3, 
                subq_0.c0 as c4
              from 
                students3 as ref_2
              where ref_2.xxxxxxxx !=
-- 694537160
 ref_2.ttt) then (select student_id3 from students)
             else (select student_id3 from students)
             end
           as c9, 
        subq_0.c1 as c10, 
        59 as c11, 
        subq_0.c0 as c12, 
        subq_0.c0 as c13, 
        subq_0.c0 as c14, 
        subq_0.c0 as c15, 
        subq_0.c0 as c16, 
        subq_0.c1 as c17, 
        (select student_id3 from students)
           as c18, 
        (select ttt from students3)
           as c19, 
        subq_0.c1 as c20, 
        subq_0.c1 as c21, 
        subq_0.c0 as c22, 
        subq_0.c1 as c23, 
        subq_0.c0 as c24, 
        subq_0.c1 as c25, 
        subq_0.c1 as c26, 
        coalesce(subq_0.c1,
          subq_0.c1) as c27, 
        subq_0.c0 as c28, 
        subq_0.c1 as c29, 
        subq_0.c1 as c30, 
        subq_0.c0 as c31, 
        (select student_id3 from students)
           as c32, 
        subq_0.c1 as c33
      from 
        (select  
              (select xxxxxxxx from students3)
                 as c0, 
              ref_0.student_id4 as c1
            from 
              students3 as ref_0
            where EXISTS (
              select  
                  ref_0.student_id4 as c0, 
                  (select student_id3 from students)
                     as c1, 
                  25 as c2, 
                  ref_0.student_id4 as c3, 
                  ref_1.student_id4 as c4, 
                  ref_0.xxxxxxxx as c5, 
                  ref_0.ttt as c6, 
                  ref_0.xxxxxxxx as c7
                from 
                  students3 as ref_1
                where ref_0.xxxxxxxx &
-- 1332032131
 ref_1.xxxxxxxx)) as subq_0
      where subq_0.c0 is not NULL) as subq_1
where (1=1)