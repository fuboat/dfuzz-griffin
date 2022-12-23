select  
  subq_0.c4 as c0, 
  ref_1.student_id as c1, 
  subq_0.c5 as c2, 
  ref_1.student_id3 as c3, 
  subq_0.c1 as c4, 
  ref_1.student_id2 as c5, 
  subq_0.c4 as c6, 
  subq_0.c13 as c7, 
  subq_0.c8 as c8, 
  (select student_id2 from students)
     as c9, 
  subq_0.c7 as c10, 
  ref_1.student_id as c11
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id3 as c3, 
          (select student_id2 from students)
             as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id3 as c10, 
          ref_0.student_id3 as c11, 
          ref_0.student_id2 as c12, 
          ref_0.student_id as c13, 
          ref_0.student_id3 as c14
        from 
          students as ref_0
        where (1=1)) as subq_0
    left join students as ref_1
    on (subq_0.c9 = ref_1.student_id )
where nullif((select xxxxxxxx from students3)
      ,
    case when (subq_0.c1 XOR
-- 1523783727
 case when ref_1.student_id is not NULL then subq_0.c8 else subq_0.c8 end
            ) 
        and (subq_0.c13 AND
-- 60308425
 (select ttt from students3)
            ) then ATAN
-- 601971323
(
        ref_1.student_id2,
        null) else ATAN
-- 601971323
(
        ref_1.student_id2,
        null) end
      ) <=
-- 2067598095
 case when (select ttt from students3)
         OR
-- 1456764098
 ref_1.student_id2 then VALUES
-- 833263497
(
      subq_0.c7) else VALUES
-- 833263497
(
      subq_0.c7) end
    