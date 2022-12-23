select  
  subq_0.c10 as c0, 
  subq_0.c1 as c1, 
  subq_0.c3 as c2, 
  13 as c3, 
  subq_0.c7 as c4, 
  subq_0.c10 as c5, 
  (select student_id3 from students)
     as c6
from 
  (select  
        ref_1.student_id2 as c0, 
        ref_1.student_id2 as c1, 
        ref_1.student_id as c2, 
        case when null &
-- 1726579530
 ref_1.student_id3 then ref_0.student_id else ref_0.student_id end
           as c3, 
        ref_1.student_id3 as c4, 
        case when ref_1.student_id3 is not NULL then ref_1.student_id else ref_1.student_id end
           as c5, 
        ref_1.student_id3 as c6, 
        ref_1.student_id as c7, 
        ref_0.student_id3 as c8, 
        ref_0.student_id2 as c9, 
        ref_1.student_id3 as c10, 
        ref_1.student_id3 as c11
      from 
        students as ref_0
          left join students as ref_1
          on (ref_0.student_id3 is not NULL)
      where (select xxxxxxxx from students3)
           ||
-- 708956831
 case when ref_1.student_id2 ^
-- 730268714
 (select ttt from students3)
               then VALUES
-- 833263497
(
            ref_1.student_id3) else VALUES
-- 833263497
(
            ref_1.student_id3) end
          ) as subq_0
where subq_0.c1 is not NULL