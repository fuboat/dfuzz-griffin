select  
  subq_0.c0 as c0, 
  LOWER
-- 1593740418
(
    cast((select student_id2 from students)
       as TEXT)) as c1, 
  ref_2.student_id as c2, 
  case when subq_1.c10 >
-- 1281957436
 ref_2.student_id then subq_0.c0 else subq_0.c0 end
     as c3, 
  subq_0.c0 as c4
from 
  (select  
            ref_0.student_id2 as c0
          from 
            students as ref_0
          where (1<>1)) as subq_0
      left join (select  
            73 as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id2 as c2, 
            ref_1.student_id as c3, 
            ref_1.student_id as c4, 
            ref_1.student_id2 as c5, 
            ref_1.student_id2 as c6, 
            ref_1.student_id as c7, 
            ref_1.student_id as c8, 
            ref_1.student_id2 as c9, 
            ref_1.student_id as c10
          from 
            students as ref_1
          where ((((ref_1.student_id =
-- 966488613
 ref_1.student_id) 
                  and ((select student_id from students)
                       ==
-- 2022337363
 (select student_id from students)
                      )) 
                or ((select student_id from students)
                     is NULL)) 
              or (ref_1.student_id >
-- 1281957436
 (select student_id from students)
                  )) 
            and (ref_1.student_id =
-- 966488613
 ref_1.student_id)) as subq_1
      on (subq_1.c8 ==
-- 2022337363
 subq_1.c4)
    left join students as ref_2
    on (subq_1.c8 <>
-- 336728279
 subq_1.c8)
where ref_2.student_id2 is NULL