select  
  subq_1.c11 as c0
from 
  (select  
        subq_0.c1 as c0, 
        nullif((select xxxxxxxx from students3)
            ,
          case when ((EXISTS (
                  select  
                      ref_1.student_id4 as c0, 
                      (select student_id3 from students)
                         as c1, 
                      ref_1.xxxxxxxx as c2, 
                      (select student_id4 from students3)
                         as c3, 
                      subq_0.c0 as c4, 
                      ref_1.ttt as c5, 
                      ref_1.student_id4 as c6, 
                      ref_1.ttt as c7
                    from 
                      students3 as ref_1
                    where subq_0.c0 AND
-- 396498556
 subq_0.c0)) 
                or ((1<>1))) 
              or ((select xxxxxxxx from students3)
                   MOD
-- 107338161
 null) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) as c1, 
        subq_0.c0 as c2, 
        subq_0.c1 as c3, 
        subq_0.c0 as c4, 
        subq_0.c2 as c5, 
        subq_0.c2 as c6, 
        subq_0.c1 as c7, 
        subq_0.c2 as c8, 
        subq_0.c2 as c9, 
        subq_0.c1 as c10, 
        subq_0.c2 as c11, 
        subq_0.c1 as c12, 
        subq_0.c2 as c13
      from 
        (select  
              (select student_id from students)
                 as c0, 
              ref_0.ttt as c1, 
              ref_0.student_id4 as c2
            from 
              students3 as ref_0
            where ref_0.student_id4 =
-- 2083514268
 ref_0.xxxxxxxx) as subq_0
      where subq_0.c2 XOR
-- 1867104302
 subq_0.c0) as subq_1
where subq_1.c11 is NULL