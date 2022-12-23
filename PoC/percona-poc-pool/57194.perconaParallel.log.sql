select  
  subq_1.c3 as c0
from 
  (select  
        subq_0.c0 as c0, 
        case when (EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_1.student_id3 as c1, 
                  ref_1.student_id3 as c2, 
                  subq_0.c0 as c3, 
                  subq_0.c0 as c4, 
                  subq_0.c0 as c5, 
                  10 as c6, 
                  subq_0.c0 as c7, 
                  subq_0.c0 as c8, 
                  subq_0.c0 as c9, 
                  ref_1.student_id as c10, 
                  subq_0.c0 as c11, 
                  ref_1.student_id as c12, 
                  ref_1.student_id3 as c13, 
                  subq_0.c0 as c14, 
                  ref_1.student_id as c15
                from 
                  students as ref_1
                where ((1<>1)) 
                  and (ref_1.student_id3 &
-- 535888197
 (select xxxxxxxx from students3)
                      ))) 
            and (EXISTS (
              select  
                  subq_0.c0 as c0, 
                  ref_2.student_id as c1, 
                  ref_2.student_id as c2, 
                  subq_0.c0 as c3, 
                  subq_0.c0 as c4
                from 
                  students as ref_2
                where (select xxxxxxxx from students3)
                     MOD
-- 629037203
 ref_2.student_id3)) then 43 else 43 end
           as c1, 
        subq_0.c0 as c2, 
        (select xxxxxxxx from students3)
           as c3, 
        subq_0.c0 as c4, 
        subq_0.c0 as c5
      from 
        (select  
              (select student_id4 from students3)
                 as c0
            from 
              students as ref_0
            where (1=1)) as subq_0
      where ((1<>1)) 
        and (subq_0.c0 >=
-- 972776057
 null)) as subq_1
where subq_1.c0 is NULL