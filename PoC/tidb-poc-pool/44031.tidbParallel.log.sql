select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  FIELD
-- 973204606
(
    subq_0.c1,
    subq_1.c1) as c2, 
  coalesce(ISNULL
-- 1839302697
(
      subq_1.c0),
    null) as c3, 
  subq_1.c0 as c4, 
  subq_0.c1 as c5
from 
  (select  
          ref_0.student_id3 as c0, 
          (select student_id from students)
             as c1
        from 
          students as ref_0
        where EXISTS (
          select  
              93 as c0, 
              ref_1.student_id as c1
            from 
              students as ref_1
            where ref_0.student_id =
-- 1503075218
 (select ttt from students3)
                )) as subq_0
    right join (select  
          ref_2.ttt as c0, 
          ref_2.student_id4 as c1
        from 
          students3 as ref_2
        where ref_2.ttt MOD
-- 142611409
 ref_2.ttt) as subq_1
    on (subq_1.c0 /
-- 546500941
 case when subq_1.c1 MOD
-- 1456764098
 subq_1.c1 then null else null end
          )
where (select xxxxxxxx from students3)
     <=
-- 2040718861
 nullif(case when (null OR
-- 1523783727
 subq_0.c1) 
        or (subq_1.c1 AND
-- 1646400734
 (select xxxxxxxx from students3)
            ) then VALUES
-- 1746943939
(
        subq_1.c0) else VALUES
-- 1746943939
(
        subq_1.c0) end
      ,
    (select xxxxxxxx from students3)
      )