select  
  subq_1.c4 as c0
from 
  (select  
        case when EXISTS (
            select  
                44 as c0, 
                ref_1.student_id3 as c1
              from 
                students as ref_1
              where (subq_0.c0 is not NULL) 
                and (ref_1.student_id3 is NULL)) then 46 else 46 end
           as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        subq_0.c0 as c3, 
        52 as c4, 
        subq_0.c1 as c5
      from 
        (select  
              (select student_id from students)
                 as c0, 
              ref_0.ttt as c1, 
              ref_0.student_id4 as c2
            from 
              students3 as ref_0
            where ref_0.student_id4 ^
-- 1145680133
 ref_0.xxxxxxxx) as subq_0
      where subq_0.c2 !=
-- 1027099147
 subq_0.c1) as subq_1
where subq_1.c2 =
-- 1874055411
 subq_1.c5