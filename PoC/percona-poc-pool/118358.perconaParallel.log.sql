select  
  subq_1.c17 as c0
from 
  (select  
        subq_0.c8 as c0, 
        case when EXISTS (
            select  
                ref_1.student_id3 as c0
              from 
                students as ref_1
              where subq_0.c9 !=
-- 1377696740
 subq_0.c9) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           as c1, 
        subq_0.c1 as c2, 
        subq_0.c5 as c3, 
        subq_0.c2 as c4, 
        subq_0.c0 as c5, 
        subq_0.c10 as c6, 
        subq_0.c9 as c7, 
        subq_0.c6 as c8, 
        subq_0.c8 as c9, 
        subq_0.c5 as c10, 
        subq_0.c2 as c11, 
        subq_0.c0 as c12, 
        subq_0.c7 as c13, 
        subq_0.c1 as c14, 
        subq_0.c10 as c15, 
        subq_0.c9 as c16, 
        subq_0.c7 as c17
      from 
        (select  
              ref_0.student_id2 as c0, 
              ref_0.student_id3 as c1, 
              ref_0.student_id2 as c2, 
              57 as c3, 
              ref_0.student_id as c4, 
              ref_0.student_id3 as c5, 
              ref_0.student_id as c6, 
              ref_0.student_id3 as c7, 
              33 as c8, 
              (select ttt from students3)
                 as c9, 
              ref_0.student_id2 as c10
            from 
              students as ref_0
            where (select ttt from students3)
                 MOD
-- 1617344224
 null) as subq_0
      where (select ttt from students3)
           <>
-- 1322092016
 subq_0.c9) as subq_1
where coalesce(case when 47 >
-- 1474007507
 subq_1.c7 then subq_1.c10 else subq_1.c10 end
      ,
    subq_1.c14) AND
-- 530402777
 coalesce(subq_1.c16,
    subq_1.c7)