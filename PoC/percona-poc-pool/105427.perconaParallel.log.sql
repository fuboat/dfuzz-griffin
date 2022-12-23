select  
  subq_1.c5 as c0, 
  subq_1.c0 as c1, 
  (select student_id4 from students3)
     as c2
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c2 as c1, 
        subq_0.c2 as c2, 
        subq_0.c2 as c3, 
        subq_0.c1 as c4, 
        subq_0.c1 as c5, 
        subq_0.c0 as c6, 
        subq_0.c1 as c7, 
        subq_0.c1 as c8, 
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                ref_1.student_id3 as c1, 
                ref_1.student_id as c2
              from 
                students as ref_1
              where (select xxxxxxxx from students3)
                   ||
-- 843073744
 subq_0.c0) then 52 else 52 end
           as c9
      from 
        (select  
              (select student_id2 from students)
                 as c0, 
              ref_0.student_id3 as c1, 
              ref_0.student_id3 as c2
            from 
              students as ref_0
            where ref_0.student_id2 /
-- 1696142208
 null) as subq_0
      where (null <>
-- 1994663713
 subq_0.c2) 
        and (subq_0.c0 ^
-- 1811255688
 subq_0.c0)) as subq_1
where subq_1.c5 ^
-- 1811255688
 subq_1.c7