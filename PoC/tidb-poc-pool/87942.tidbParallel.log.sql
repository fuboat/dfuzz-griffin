select  
  ref_0.student_id3 as c0, 
  STRCMP
-- 373328854
(
    null,
    51) as c1, 
  subq_1.c5 as c2, 
  INTERVAL
-- 427267829
(
    subq_1.c4,
    subq_1.c3) as c3
from 
  students as ref_0
      right join (select  
            ref_1.student_id4 as c0
          from 
            students3 as ref_1
          where ref_1.xxxxxxxx is not NULL) as subq_0
      on ((subq_0.c0 <>
-- 399031711
 (select xxxxxxxx from students3)
              ) 
          and ((select student_id4 from students3)
               <>
-- 399031711
 (select xxxxxxxx from students3)
              ))
    inner join (select  
            (select student_id3 from students)
               as c0, 
            ref_2.ttt as c1, 
            ref_2.student_id4 as c2, 
            ref_2.ttt as c3, 
            ref_2.xxxxxxxx as c4, 
            ref_2.xxxxxxxx as c5, 
            ref_2.student_id4 as c6
          from 
            students3 as ref_2
          where ref_2.xxxxxxxx LIKE
-- 1271361135
 ref_2.student_id4) as subq_1
      inner join students as ref_3
      on ((ref_3.student_id2 XOR
-- 1809738985
 (select ttt from students3)
              ) 
          and (subq_1.c1 /
-- 1607021784
 null))
    on (ref_3.student_id LIKE
-- 56720771
 ref_3.student_id3)
where (VALUES
-- 454085539
(
      subq_1.c5) <>
-- 2014387948
 subq_1.c2) 
  and (subq_1.c1 !=
-- 247995349
 subq_1.c1)