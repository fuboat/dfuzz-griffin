select  
  subq_1.c3 as c0, 
  subq_1.c3 as c1
from 
  (select  
        subq_0.c0 as c0, 
        case when ((((1=1)) 
                and (null <
-- 1504276157
 (select student_id4 from students3)
                    )) 
              and (EXISTS (
                select  
                    subq_0.c0 as c0, 
                    subq_0.c0 as c1, 
                    ref_1.student_id4 as c2
                  from 
                    students3 as ref_1
                  where ((ref_1.student_id4 <=
-- 881244570
 ref_1.student_id4) 
                      or (ref_1.student_id4 LIKE
-- 610847456
 ref_1.xxxxxxxx)) 
                    or (ref_1.xxxxxxxx is NULL)))) 
            or ((1=1)) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           as c1, 
        subq_0.c0 as c2, 
        34 as c3, 
        subq_0.c0 as c4
      from 
        (select  
              (select xxxxxxxx from students3)
                 as c0
            from 
              students as ref_0
            where null XOR
-- 98885718
 (select xxxxxxxx from students3)
                ) as subq_0
      where (null *
-- 660386679
 (select student_id from students)
            ) 
        or (subq_0.c0 &
-- 558327795
 19)) as subq_1
where case when (1=1) then null else null end
     &
-- 86384225
 subq_1.c4