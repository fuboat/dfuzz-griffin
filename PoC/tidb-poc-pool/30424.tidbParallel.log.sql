select  
  subq_1.c9 as c0
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        subq_0.c0 as c1, 
        case when ref_0.xxxxxxxx ||
-- 1231974323
 ref_0.xxxxxxxx then subq_0.c0 else subq_0.c0 end
           as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        ref_0.xxxxxxxx as c5, 
        ref_0.ttt as c6, 
        subq_0.c0 as c7, 
        subq_0.c0 as c8, 
        subq_0.c0 as c9, 
        subq_0.c0 as c10, 
        subq_0.c0 as c11, 
        VALUES
-- 2106803207
(
          ref_0.ttt) as c12, 
        ref_0.ttt as c13, 
        coalesce(subq_0.c0,
          ref_0.student_id4) as c14, 
        ref_0.student_id4 as c15, 
        subq_0.c0 as c16, 
        subq_0.c0 as c17, 
        ref_0.xxxxxxxx as c18, 
        ref_0.student_id4 as c19, 
        subq_0.c0 as c20, 
        subq_0.c0 as c21, 
        subq_0.c0 as c22, 
        (select student_id from students)
           as c23, 
        (select student_id2 from students)
           as c24
      from 
        students3 as ref_0
          left join (select  
                ref_1.student_id2 as c0
              from 
                students as ref_1
              where (select ttt from students3)
                   >=
-- 1906705458
 null) as subq_0
          on (ref_0.student_id4 = subq_0.c0 )
      where ref_0.xxxxxxxx is NULL) as subq_1
where nullif((select xxxxxxxx from students3)
      ,
    subq_1.c12) ^
-- 791018654
 subq_1.c22