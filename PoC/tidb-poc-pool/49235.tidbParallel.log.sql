select  
  case when subq_1.c2 >=
-- 114723506
 null then subq_1.c2 else subq_1.c2 end
     as c0
from 
  students as ref_0
    right join (select  
          subq_0.c0 as c0, 
          coalesce(subq_0.c0,
            subq_0.c1) as c1, 
          TIMESTAMP
-- 1761855727
(
            null) as c2
        from 
          (select  
                ref_1.student_id2 as c0, 
                ref_1.student_id3 as c1, 
                79 as c2
              from 
                students as ref_1
              where null <
-- 480298490
 ref_1.student_id) as subq_0
        where (null ^
-- 1968217462
 null) 
          or (null ^
-- 235745791
 subq_0.c1)) as subq_1
    on (subq_1.c0 !=
-- 35005211
 (select xxxxxxxx from students3)
          )
where nullif(null,
    (select xxxxxxxx from students3)
      ) =
-- 1414647625
 nullif(ref_0.student_id2,
    VALUES
-- 925357509
(
      subq_1.c2))