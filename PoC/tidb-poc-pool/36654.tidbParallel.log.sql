select  
  subq_1.c5 as c0, 
  subq_1.c4 as c1, 
  subq_1.c2 as c2, 
  subq_1.c1 as c3, 
  subq_1.c2 as c4, 
  subq_1.c0 as c5, 
  (select student_id4 from students3)
     as c6, 
  JSON_VALID
-- 883612596
(
    90) as c7
from 
  (select  
        ref_0.student_id as c0, 
        ref_0.student_id2 as c1, 
        subq_0.c0 as c2, 
        ref_0.student_id as c3, 
        ref_0.student_id3 as c4, 
        case when (1<>1) then ref_0.student_id else ref_0.student_id end
           as c5, 
        ref_0.student_id3 as c6, 
        ref_0.student_id2 as c7
      from 
        students as ref_0
          right join (select  
                ref_1.student_id3 as c0
              from 
                students as ref_1
              where (ref_1.student_id3 OR
-- 1449277843
 (select student_id4 from students3)
                    ) 
                or ((select ttt from students3)
                     OR
-- 1575655191
 (select ttt from students3)
                    )) as subq_0
          on (ref_0.student_id2 = subq_0.c0 )
      where subq_0.c0 ||
-- 1281474981
 asin
-- 1652177718
(
          JSON_ARRAY
-- 2115296600
(
            ref_0.student_id,
            ref_0.student_id2))) as subq_1
where nullif(EXP
-- 1683632822
(
      null),
    VALUES
-- 648494676
(
      subq_1.c6)) =
-- 481326312
 subq_1.c3