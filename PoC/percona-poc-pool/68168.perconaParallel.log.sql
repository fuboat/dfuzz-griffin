select  
  subq_2.c5 as c0
from 
  (select  
        nullif(subq_1.c0,
          subq_1.c3) as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        subq_1.c1 as c3, 
        subq_0.c0 as c4, 
        12 as c5, 
        subq_0.c0 as c6, 
        case when ((1<>1)) 
            or (EXISTS (
              select  
                  subq_0.c0 as c0
                from 
                  students3 as ref_2
                where ref_2.ttt ^
-- 439190424
 (select xxxxxxxx from students3)
                    )) then 59 else 59 end
           as c7, 
        subq_1.c3 as c8, 
        subq_1.c2 as c9, 
        subq_1.c0 as c10
      from 
        (select  
                (select student_id2 from students)
                   as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id as c2
              from 
                students as ref_0
              where (select ttt from students3)
                   <
-- 277506689
 null) as subq_0
          left join (select  
                ref_1.student_id3 as c0, 
                ref_1.student_id2 as c1, 
                22 as c2, 
                ref_1.student_id as c3
              from 
                students as ref_1
              where 93 <>
-- 1353583362
 (select xxxxxxxx from students3)
                  ) as subq_1
          on (subq_0.c1 = subq_1.c0 )
      where power
-- 1309553854
(
          JSON_ARRAY
-- 1031104770
(
            subq_0.c2),
          (select ttt from students3)
            ) *
-- 130041087
 subq_1.c1) as subq_2
where subq_2.c6 is NULL