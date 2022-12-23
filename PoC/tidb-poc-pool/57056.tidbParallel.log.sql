select  
  subq_0.c11 as c0
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id3 as c2, 
          80 as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id3 as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id2 as c10, 
          ref_0.student_id2 as c11, 
          ref_0.student_id as c12, 
          ref_0.student_id as c13
        from 
          students as ref_0
        where (((select ttt from students3)
                 XOR
-- 1129656473
 ref_0.student_id2) 
            and ((null OR
-- 1368148863
 ref_0.student_id) 
              or (null <>
-- 503426866
 (select xxxxxxxx from students3)
                  ))) 
          or (null <=
-- 2123472891
 ref_0.student_id)) as subq_0
    inner join (select  
          42 as c0, 
          (select xxxxxxxx from students3)
             as c1, 
          ref_1.ttt as c2, 
          (select student_id from students)
             as c3, 
          ref_2.student_id2 as c4, 
          ref_2.student_id3 as c5, 
          ref_2.student_id2 as c6
        from 
          students3 as ref_1
            right join students as ref_2
            on (ref_1.xxxxxxxx &&
-- 347188233
 ref_1.xxxxxxxx)
        where ref_2.student_id3 is not NULL) as subq_1
    on (VALUES
-- 298969164
(
          subq_1.c2) MOD
-- 301275405
 subq_1.c2)
where subq_1.c1 XOR
-- 1433930114
 subq_1.c2