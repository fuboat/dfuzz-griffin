select  
  66 as c0
from 
  (select  
        subq_0.c0 as c0, 
        case when EXISTS (
            select  
                (select student_id2 from students)
                   as c0, 
                ref_2.student_id4 as c1, 
                ref_2.xxxxxxxx as c2, 
                subq_0.c0 as c3, 
                ref_2.xxxxxxxx as c4, 
                ref_2.student_id4 as c5, 
                ref_2.xxxxxxxx as c6, 
                ref_2.xxxxxxxx as c7, 
                ref_2.ttt as c8, 
                subq_0.c0 as c9, 
                ref_2.xxxxxxxx as c10
              from 
                students3 as ref_2
              where subq_0.c0 <>
-- 1093546653
 ref_2.xxxxxxxx) then 33 else 33 end
           as c1, 
        subq_0.c0 as c2
      from 
        (select  
              (select student_id4 from students3)
                 as c0
            from 
              students as ref_0
            where ((select xxxxxxxx from students3)
                   |
-- 537179151
 (select ttt from students3)
                  ) 
              and (EXISTS (
                select  
                    (select xxxxxxxx from students3)
                       as c0, 
                    100 as c1, 
                    ref_0.student_id as c2
                  from 
                    students3 as ref_1
                  where (ref_0.student_id3 MOD
-- 2101204771
 ref_1.xxxxxxxx) 
                    or (ref_1.xxxxxxxx |
-- 537179151
 (select ttt from students3)
                        )))) as subq_0
      where ST_GeomFromText
-- 1561451467
(
          (select ttt from students3)
            ,
          case when null ||
-- 843297323
 subq_0.c0 then null else null end
            ) is not NULL) as subq_1
where subq_1.c0 is NULL