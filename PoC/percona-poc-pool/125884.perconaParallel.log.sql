select  
  68 as c0
from 
  (select  
        case when EXISTS (
            select  
                ref_1.student_id as c0, 
                ref_1.student_id3 as c1, 
                ref_1.student_id3 as c2, 
                subq_0.c0 as c3, 
                (select student_id4 from students3)
                   as c4, 
                ref_1.student_id as c5, 
                subq_0.c0 as c6, 
                subq_0.c0 as c7
              from 
                students as ref_1
              where ref_1.student_id3 XOR
-- 1851932266
 null) then 100 else 100 end
           as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        subq_0.c0 as c3
      from 
        (select  
              (select ttt from students3)
                 as c0
            from 
              students3 as ref_0
            where ref_0.student_id4 |
-- 1380621461
 ref_0.xxxxxxxx) as subq_0
      where subq_0.c0 is NULL) as subq_1
where EXISTS (
  select  
      subq_1.c1 as c0, 
      ref_2.student_id2 as c1, 
      ref_2.student_id2 as c2, 
      subq_1.c3 as c3, 
      ref_2.student_id2 as c4, 
      nullif(subq_1.c2,
        subq_1.c1) as c5
    from 
      students as ref_2
    where subq_1.c1 is NULL)