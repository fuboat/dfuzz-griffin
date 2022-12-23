select  
  (select xxxxxxxx from students3)
     as c0
from 
  (select  
        case when EXISTS (
            select  
                ref_2.student_id as c0, 
                ref_2.student_id2 as c1, 
                (select ttt from students3)
                   as c2
              from 
                students as ref_2
              where subq_0.c1 =
-- 1224007153
 subq_0.c1) then (select ttt from students3)
             else (select ttt from students3)
             end
           as c0, 
        subq_0.c1 as c1, 
        subq_0.c5 as c2
      from 
        (select  
              ref_0.student_id3 as c0, 
              (select xxxxxxxx from students3)
                 as c1, 
              ref_1.student_id2 as c2, 
              ref_0.student_id2 as c3, 
              ref_1.student_id as c4, 
              ref_1.student_id2 as c5, 
              ref_1.student_id3 as c6
            from 
              students as ref_0
                right join students as ref_1
                on ((select student_id2 from students)
                       is not NULL)
            where (select ttt from students3)
                 ^
-- 1702102891
 (select student_id from students)
                ) as subq_0
      where EXISTS (
        select  
            ref_3.student_id4 as c0, 
            ref_3.xxxxxxxx as c1, 
            subq_0.c5 as c2, 
            ref_3.xxxxxxxx as c3
          from 
            students3 as ref_3
          where (1<>1))) as subq_1
where coalesce(subq_1.c1,
    subq_1.c1) /
-- 1036836409
 subq_1.c1