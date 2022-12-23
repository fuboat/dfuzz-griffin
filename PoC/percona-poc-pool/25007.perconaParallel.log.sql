select  
  subq_1.c1 as c0, 
  subq_1.c4 as c1, 
  nullif(subq_1.c8,
    subq_1.c0) as c2, 
  subq_1.c4 as c3, 
  subq_1.c5 as c4, 
  subq_1.c4 as c5, 
  subq_1.c8 as c6, 
  subq_1.c7 as c7, 
  subq_1.c2 as c8, 
  subq_1.c1 as c9, 
  subq_1.c2 as c10
from 
  (select  
        subq_0.c6 as c0, 
        subq_0.c3 as c1, 
        subq_0.c5 as c2, 
        93 as c3, 
        subq_0.c2 as c4, 
        subq_0.c0 as c5, 
        case when (null >=
-- 546846708
 (select xxxxxxxx from students3)
                ) 
            or (EXISTS (
              select  
                  ref_1.student_id3 as c0, 
                  ref_1.student_id2 as c1, 
                  24 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_1.student_id3 as c4
                from 
                  students as ref_1
                where subq_0.c7 /
-- 899594349
 subq_0.c7)) then 82 else 82 end
           as c6, 
        subq_0.c4 as c7, 
        subq_0.c2 as c8
      from 
        (select  
              ref_0.student_id2 as c0, 
              ref_0.student_id as c1, 
              ref_0.student_id as c2, 
              ref_0.student_id as c3, 
              ref_0.student_id3 as c4, 
              ref_0.student_id as c5, 
              ref_0.student_id3 as c6, 
              (select ttt from students3)
                 as c7, 
              ref_0.student_id3 as c8
            from 
              students as ref_0
            where ref_0.student_id2 is NULL) as subq_0
      where subq_0.c7 /
-- 899594349
 subq_0.c7) as subq_1
where subq_1.c4 %
-- 1180167560
 subq_1.c1