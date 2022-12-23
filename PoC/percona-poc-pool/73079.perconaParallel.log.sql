select  
  ref_2.student_id4 as c0
from 
  (select  
          subq_0.c0 as c0, 
          subq_0.c0 as c1, 
          (select xxxxxxxx from students3)
             as c2, 
          subq_0.c0 as c3, 
          subq_0.c0 as c4, 
          subq_0.c0 as c5, 
          subq_0.c0 as c6, 
          subq_0.c0 as c7, 
          subq_0.c0 as c8, 
          case when EXISTS (
              select  
                  subq_0.c0 as c0, 
                  ref_1.student_id as c1, 
                  ref_1.student_id2 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_1.student_id3 as c4, 
                  subq_0.c0 as c5, 
                  subq_0.c0 as c6
                from 
                  students as ref_1
                where (select ttt from students3)
                     &&
-- 974835267
 null) then (select student_id4 from students3)
               else (select student_id4 from students3)
               end
             as c9, 
          subq_0.c0 as c10
        from 
          (select  
                (select student_id2 from students)
                   as c0
              from 
                students as ref_0
              where null MOD
-- 1274338866
 null) as subq_0
        where subq_0.c0 &&
-- 348309825
 subq_0.c0) as subq_1
    inner join students3 as ref_2
    on (subq_1.c2 &
-- 254727724
 ref_2.ttt)
where ref_2.xxxxxxxx ^
-- 1923456559
 null