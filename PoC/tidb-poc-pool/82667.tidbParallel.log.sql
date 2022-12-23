select  
  ref_1.student_id2 as c0, 
  subq_0.c1 as c1, 
  47 as c2, 
  ref_1.student_id as c3, 
  ref_1.student_id2 as c4, 
  66 as c5
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id3 as c1, 
          (select student_id4 from students3)
             as c2, 
          ref_0.student_id as c3
        from 
          students as ref_0
        where (select xxxxxxxx from students3)
             <
-- 2140634059
 null) as subq_0
    left join students as ref_1
    on ((null &&
-- 518774697
 subq_0.c2) 
        and (((((select student_id from students)
                   &
-- 125787401
 subq_0.c0) 
              or ((select xxxxxxxx from students3)
                   XOR
-- 1533422750
 100)) 
            or ((select ttt from students3)
                 &
-- 1850408031
 (select xxxxxxxx from students3)
                )) 
          or (((select student_id4 from students3)
                 is NULL) 
            and (ref_1.student_id is NULL))))
where (select xxxxxxxx from students3)
     &
-- 43829331
 case when (1=1) then nullif(CRC32
-- 2107889310
(
        ref_1.student_id),
      TIMEDIFF
-- 1344281216
(
        case when (select ttt from students3)
               is not NULL then VALUES
-- 1725131496
(
            ref_1.student_id3) else VALUES
-- 1725131496
(
            ref_1.student_id3) end
          ,
        ref_1.student_id)) else nullif(CRC32
-- 2107889310
(
        ref_1.student_id),
      TIMEDIFF
-- 1344281216
(
        case when (select ttt from students3)
               is not NULL then VALUES
-- 1725131496
(
            ref_1.student_id3) else VALUES
-- 1725131496
(
            ref_1.student_id3) end
          ,
        ref_1.student_id)) end
    