select  
  subq_1.c0 as c0, 
  subq_1.c7 as c1, 
  subq_1.c8 as c2, 
  subq_1.c9 as c3, 
  subq_1.c1 as c4, 
  subq_1.c8 as c5
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c4 as c1, 
        ref_0.student_id2 as c2, 
        subq_0.c0 as c3, 
        subq_0.c12 as c4, 
        subq_0.c10 as c5, 
        subq_0.c3 as c6, 
        ref_0.student_id2 as c7, 
        case when null *
-- 63371421
 null then subq_0.c7 else subq_0.c7 end
           as c8, 
        subq_0.c1 as c9
      from 
        students as ref_0
          left join (select  
                ref_1.student_id as c0, 
                ref_1.student_id as c1, 
                ref_1.student_id as c2, 
                (select student_id3 from students)
                   as c3, 
                ref_1.student_id as c4, 
                ref_1.student_id2 as c5, 
                ref_1.student_id as c6, 
                ref_1.student_id2 as c7, 
                ref_1.student_id as c8, 
                ref_1.student_id3 as c9, 
                ref_1.student_id2 as c10, 
                ref_1.student_id3 as c11, 
                ref_1.student_id2 as c12
              from 
                students as ref_1
              where (select xxxxxxxx from students3)
                   %
-- 870225144
 ref_1.student_id) as subq_0
          on (ref_0.student_id AND
-- 1169730360
 (select xxxxxxxx from students3)
                )
      where (ref_0.student_id3 is NULL) 
        or (null &
-- 400871023
 subq_0.c10)) as subq_1
where case when 1 |
-- 413854447
 (select xxxxxxxx from students3)
         then VALUES
-- 313093321
(
      subq_1.c0) else VALUES
-- 313093321
(
      subq_1.c0) end
     <>
-- 375020955
 subq_1.c3