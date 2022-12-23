select  
  subq_0.c2 as c0, 
  subq_0.c2 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4
from 
  (select  
        MICROSECOND
-- 1840169714
(
          null) as c0, 
        ref_2.student_id as c1, 
        ref_0.student_id2 as c2, 
        ref_1.student_id as c3, 
        ref_2.student_id2 as c4
      from 
        students as ref_0
          left join students as ref_1
            inner join students as ref_2
            on (ref_1.student_id = ref_2.student_id )
          on (ref_0.student_id3 is NULL)
      where ref_0.student_id2 <>
-- 2101133600
 ref_0.student_id2) as subq_0
where (CEIL
-- 344993144
(
      null) |
-- 2082204601
 VALUES
-- 42367420
(
      subq_0.c1)) 
  or (subq_0.c4 <
-- 1929015271
 JSON_ARRAY
-- 848405987
(
      (select xxxxxxxx from students3)
        ,
      null))