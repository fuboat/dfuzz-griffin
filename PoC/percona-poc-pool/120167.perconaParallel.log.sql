select  
  (select student_id4 from students3)
     as c0
from 
  (select  
        subq_0.c0 as c0, 
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                ref_1.xxxxxxxx as c1
              from 
                students3 as ref_1
              where ref_1.ttt *
-- 200747796
 (select xxxxxxxx from students3)
                  ) then (select student_id from students)
             else (select student_id from students)
             end
           as c1, 
        subq_0.c0 as c2, 
        subq_0.c0 as c3
      from 
        (select  
              (select ttt from students3)
                 as c0
            from 
              students3 as ref_0
            where (1=1)) as subq_0
      where (((((select xxxxxxxx from students3)
                   >=
-- 1415505363
 null) 
              and (57 >
-- 630668850
 (select student_id from students)
                  )) 
            and ((select student_id4 from students3)
                 <>
-- 638422090
 subq_0.c0)) 
          or ((subq_0.c0 <=
-- 1977648522
 (select xxxxxxxx from students3)
                ) 
            and ((subq_0.c0 is NULL) 
              or ((select xxxxxxxx from students3)
                   &&
-- 269455306
 (select student_id4 from students3)
                  )))) 
        or (EXISTS (
          select  
              (select xxxxxxxx from students3)
                 as c0, 
              ref_2.xxxxxxxx as c1, 
              subq_0.c0 as c2, 
              subq_0.c0 as c3, 
              ref_2.student_id4 as c4
            from 
              students3 as ref_2
            where (1<>1)))) as subq_1
where (1=1)