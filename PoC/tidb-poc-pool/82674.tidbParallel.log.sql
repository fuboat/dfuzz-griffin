select  
  ref_2.student_id as c0, 
  (select student_id2 from students)
     as c1, 
  case when subq_0.c0 <>
-- 1819635083
 case when subq_0.c0 <
-- 338872657
 subq_0.c0 then FIELD
-- 80689481
(
          ref_2.student_id3,
          subq_0.c0) else FIELD
-- 80689481
(
          ref_2.student_id3,
          subq_0.c0) end
         then ref_2.student_id3 else ref_2.student_id3 end
     as c2, 
  ref_2.student_id as c3, 
  subq_0.c1 as c4, 
  subq_0.c0 as c5, 
  coalesce(subq_0.c1,
    (select student_id4 from students3)
      ) as c6, 
  ref_2.student_id3 as c7
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_1.student_id4 as c1
        from 
          students3 as ref_0
            inner join students3 as ref_1
            on (ref_0.xxxxxxxx LIKE
-- 2126925575
 ref_0.xxxxxxxx)
        where ref_1.student_id4 <
-- 2132885249
 ref_1.student_id4) as subq_0
    right join students as ref_2
    on ((select ttt from students3)
           ^
-- 511574682
 ref_2.student_id2)
where subq_0.c1 OR
-- 630466327
 case when subq_0.c0 is not NULL then VALUES
-- 1616090023
(
      subq_0.c0) else VALUES
-- 1616090023
(
      subq_0.c0) end
    