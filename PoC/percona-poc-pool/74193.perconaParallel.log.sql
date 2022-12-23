select  
  subq_1.c0 as c0, 
  ST_IsClosed
-- 738217508
(
    subq_1.c9) as c1
from 
  (select  
        (select student_id4 from students3)
           as c0, 
        subq_0.c8 as c1, 
        subq_0.c1 as c2, 
        subq_0.c8 as c3, 
        subq_0.c1 as c4, 
        subq_0.c10 as c5, 
        subq_0.c7 as c6, 
        case when EXISTS (
            select  
                subq_0.c6 as c0
              from 
                students as ref_1
              where ((select student_id3 from students)
                     is not NULL) 
                or ((1=1))) then ST_GeometryFromWKB
-- 224331510
(
            null) else ST_GeometryFromWKB
-- 224331510
(
            null) end
           as c7, 
        (select student_id2 from students)
           as c8, 
        (select xxxxxxxx from students3)
           as c9, 
        subq_0.c7 as c10, 
        subq_0.c3 as c11, 
        subq_0.c6 as c12, 
        subq_0.c4 as c13, 
        subq_0.c10 as c14, 
        subq_0.c8 as c15, 
        subq_0.c8 as c16, 
        subq_0.c6 as c17, 
        subq_0.c10 as c18, 
        subq_0.c9 as c19, 
        JSON_VALID
-- 1807524934
(
          (select xxxxxxxx from students3)
            ) as c20, 
        (select student_id from students)
           as c21
      from 
        (select  
              ref_0.student_id as c0, 
              11 as c1, 
              ref_0.student_id as c2, 
              ref_0.student_id2 as c3, 
              ref_0.student_id3 as c4, 
              ref_0.student_id3 as c5, 
              (select ttt from students3)
                 as c6, 
              ref_0.student_id as c7, 
              ref_0.student_id3 as c8, 
              ref_0.student_id3 as c9, 
              ref_0.student_id3 as c10, 
              62 as c11
            from 
              students as ref_0
            where ref_0.student_id2 %
-- 231814243
 null) as subq_0
      where (select xxxxxxxx from students3)
           <>
-- 435959343
 subq_0.c6) as subq_1
where ((subq_1.c10 is not NULL) 
    or (subq_1.c9 &
-- 1790665339
 subq_1.c12)) 
  and ((select xxxxxxxx from students3)
       XOR
-- 1380235899
 subq_1.c17)