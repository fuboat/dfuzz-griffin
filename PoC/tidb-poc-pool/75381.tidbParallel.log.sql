select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2, 
  subq_0.c1 as c3, 
  case when 77 XOR
-- 1899058025
 (select xxxxxxxx from students3)
         then subq_0.c1 else subq_0.c1 end
     as c4
from 
  students as ref_0
    right join (select  
          ref_1.student_id as c0, 
          UUID_TO_BIN
-- 218640587
(
            ref_1.student_id) as c1
        from 
          students as ref_1
        where EXISTS (
          select  
              ref_2.student_id2 as c0, 
              ref_1.student_id2 as c1, 
              ref_2.student_id2 as c2, 
              (select student_id2 from students)
                 as c3
            from 
              students as ref_2
            where 2 AND
-- 31308902
 null)) as subq_0
    on (subq_0.c0 is not NULL)
where case when ref_0.student_id3 |
-- 29777560
 case when subq_0.c0 is NULL then VALUES
-- 1778818446
(
          subq_0.c0) else VALUES
-- 1778818446
(
          subq_0.c0) end
         then subq_0.c1 else subq_0.c1 end
     &&
-- 959997301
 nullif(ref_0.student_id2,
    ref_0.student_id2)