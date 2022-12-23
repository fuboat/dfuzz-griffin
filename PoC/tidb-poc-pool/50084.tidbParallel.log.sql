select  
  subq_0.c0 as c0, 
  (select ttt from students3)
     as c1, 
  subq_0.c2 as c2
from 
  (select  
            18 as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id as c3, 
            (select xxxxxxxx from students3)
               as c4, 
            ref_0.student_id3 as c5, 
            ref_0.student_id as c6, 
            ref_0.student_id as c7, 
            ref_0.student_id as c8, 
            ref_0.student_id as c9
          from 
            students as ref_0
          where null >
-- 1061509000
 ref_0.student_id2) as subq_0
      inner join students as ref_1
      on (subq_0.c8 <>
-- 1875036381
 null)
    right join students as ref_2
    on (ref_1.student_id = ref_2.student_id )
where subq_0.c4 <=
-- 1989344198
 case when DEGREES
-- 1310176736
(
        VALUES
-- 1689977674
(
          subq_0.c4)) &
-- 1908636548
 coalesce(case when ref_1.student_id2 is not NULL then null else null end
          ,
        null) then COALESCE
-- 1074653128
(
      subq_0.c1,
      subq_0.c0) else COALESCE
-- 1074653128
(
      subq_0.c1,
      subq_0.c0) end
    