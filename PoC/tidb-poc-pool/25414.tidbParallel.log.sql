select  
  subq_1.c11 as c0, 
  subq_1.c13 as c1, 
  subq_1.c6 as c2, 
  subq_1.c10 as c3, 
  (select ttt from students3)
     as c4
from 
  (select  
        subq_0.c3 as c0, 
        ref_1.xxxxxxxx as c1, 
        subq_0.c2 as c2, 
        subq_0.c0 as c3, 
        subq_0.c1 as c4, 
        case when subq_0.c3 is NULL then 76 else 76 end
           as c5, 
        (select student_id2 from students)
           as c6, 
        subq_0.c3 as c7, 
        ref_1.ttt as c8, 
        ref_1.ttt as c9, 
        ref_1.xxxxxxxx as c10, 
        subq_0.c3 as c11, 
        subq_0.c0 as c12, 
        subq_0.c1 as c13, 
        ref_1.student_id4 as c14
      from 
        (select  
                ref_0.student_id as c0, 
                ref_0.student_id2 as c1, 
                50 as c2, 
                ref_0.student_id as c3
              from 
                students as ref_0
              where ref_0.student_id2 ^
-- 137150484
 (select xxxxxxxx from students3)
                  ) as subq_0
          left join students3 as ref_1
          on ((1=1))
      where (1=1)) as subq_1
where VALUES
-- 1577583959
(
    subq_1.c13) !=
-- 2022848525
 subq_1.c8