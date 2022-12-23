select  
  subq_0.c1 as c0
from 
  students as ref_0
    left join (select  
          ref_1.student_id3 as c0, 
          ref_1.student_id2 as c1, 
          63 as c2, 
          ref_1.student_id as c3, 
          ref_1.student_id3 as c4
        from 
          students as ref_1
        where (ref_1.student_id2 is not NULL) 
          or (null >=
-- 1904545986
 (select xxxxxxxx from students3)
              )) as subq_0
    on (ref_0.student_id = subq_0.c0 )
where nullif(DATEDIFF
-- 1228088044
(
      ref_0.student_id3,
      VALUES
-- 1221626687
(
        ref_0.student_id2)),
    RIGHT
-- 345825822
(
      subq_0.c1,
      ref_0.student_id2)) %
-- 216125060
 (select ttt from students3)
    