select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_0.student_id3 as c1
      from 
        students as ref_0
            inner join students as ref_1
            on ((1=1))
          left join students as ref_2
          on ((1<>1))
      where null <>
-- 1469262009
 ref_0.student_id2) as subq_0
where null !=
-- 336465782
 coalesce(coalesce(JSON_OBJECT
-- 1781459970
(
        subq_0.c0,
        VALUES
-- 6555366
(
          subq_0.c0)),
      null),
    YEARWEEK
-- 1641511058
(
      (select xxxxxxxx from students3)
        ,
      subq_0.c0))