select  
  subq_1.c8 as c0, 
  nullif(84,
    subq_1.c1) as c1
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c0 as c1, 
        18 as c2, 
        subq_0.c1 as c3, 
        (select xxxxxxxx from students3)
           as c4, 
        case when EXISTS (
            select  
                ref_1.student_id2 as c0, 
                ref_1.student_id3 as c1, 
                ref_1.student_id3 as c2, 
                subq_0.c0 as c3, 
                ref_1.student_id3 as c4, 
                (select xxxxxxxx from students3)
                   as c5
              from 
                students as ref_1
              where subq_0.c1 ||
-- 221374302
 null) then 49 else 49 end
           as c5, 
        subq_0.c1 as c6, 
        subq_0.c1 as c7, 
        subq_0.c0 as c8, 
        subq_0.c1 as c9
      from 
        (select  
              (select student_id from students)
                 as c0, 
              (select student_id from students)
                 as c1, 
              ref_0.student_id4 as c2
            from 
              students3 as ref_0
            where ref_0.ttt =
-- 311034941
 ref_0.xxxxxxxx) as subq_0
      where (select xxxxxxxx from students3)
           =
-- 531602633
 null) as subq_1
where subq_1.c6 ||
-- 1954024593
 coalesce(null,
    nullif(null,
      null))