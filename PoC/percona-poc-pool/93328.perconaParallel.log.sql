select  
  subq_1.c8 as c0
from 
  (select  
        ISNULL
-- 1626971110
(
          case when EXISTS (
              select  
                  subq_0.c2 as c0, 
                  ref_1.student_id as c1, 
                  ref_1.student_id3 as c2
                from 
                  students as ref_1
                where (((select ttt from students3)
                         <=
-- 618368255
 (select xxxxxxxx from students3)
                        ) 
                    and ((1=1))) 
                  and ((select ttt from students3)
                       %
-- 242413208
 null)) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) as c0, 
        subq_0.c3 as c1, 
        subq_0.c3 as c2, 
        (select student_id from students)
           as c3, 
        subq_0.c0 as c4, 
        subq_0.c0 as c5, 
        (select student_id3 from students)
           as c6, 
        subq_0.c1 as c7, 
        subq_0.c3 as c8, 
        subq_0.c0 as c9, 
        subq_0.c1 as c10, 
        subq_0.c0 as c11, 
        subq_0.c2 as c12, 
        subq_0.c1 as c13, 
        subq_0.c1 as c14, 
        (select ttt from students3)
           as c15, 
        subq_0.c0 as c16, 
        42 as c17, 
        95 as c18, 
        subq_0.c0 as c19, 
        subq_0.c0 as c20, 
        subq_0.c0 as c21
      from 
        (select  
              ref_0.student_id2 as c0, 
              ref_0.student_id3 as c1, 
              (select student_id2 from students)
                 as c2, 
              ref_0.student_id as c3, 
              ref_0.student_id3 as c4
            from 
              students as ref_0
            where ref_0.student_id3 <=
-- 1856653291
 (select ttt from students3)
                ) as subq_0
      where (null MOD
-- 1097743431
 subq_0.c0) 
        and (subq_0.c2 MOD
-- 920050943
 null)) as subq_1
where subq_1.c15 AND
-- 1455603454
 subq_1.c15