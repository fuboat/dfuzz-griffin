select  
  INSTR
-- 1749757806
(
    subq_0.c10,
    76) as c0, 
  nullif(subq_0.c11,
    ref_1.student_id3) as c1, 
  case when (select student_id3 from students)
         is NULL then subq_0.c7 else subq_0.c7 end
     as c2, 
  subq_0.c0 as c3
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id3 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id3 as c7, 
          45 as c8, 
          ref_0.student_id as c9, 
          (select ttt from students3)
             as c10, 
          ref_0.student_id as c11
        from 
          students as ref_0
        where ((((1<>1)) 
              or (((select ttt from students3)
                     %
-- 1059961393
 null) 
                and (null MOD
-- 1369602726
 null))) 
            or (ref_0.student_id <>
-- 1876855542
 (select student_id from students)
                )) 
          or ((null <>
-- 1823089412
 null) 
            and (ref_0.student_id <
-- 6939507
 null))) as subq_0
    right join students as ref_1
    on (subq_0.c5 %
-- 149798315
 subq_0.c10)
where ((VALUES
-- 2070199088
(
        subq_0.c1) is NULL) 
    or (subq_0.c4 AND
-- 1192707556
 case when (subq_0.c9 <
-- 243268139
 subq_0.c10) 
          or (subq_0.c7 LIKE
-- 655495367
 (select xxxxxxxx from students3)
              ) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        )) 
  or (ref_1.student_id3 is not NULL)