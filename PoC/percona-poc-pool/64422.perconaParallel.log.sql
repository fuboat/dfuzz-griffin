select  
  subq_1.c1 as c0, 
  subq_1.c3 as c1, 
  subq_1.c3 as c2
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c1 as c1, 
        subq_0.c0 as c2, 
        subq_0.c1 as c3, 
        subq_0.c1 as c4, 
        subq_0.c0 as c5, 
        case when (((select xxxxxxxx from students3)
                   OR
-- 1387533747
 null) 
              and ((select xxxxxxxx from students3)
                   %
-- 1103673636
 (select ttt from students3)
                  )) 
            and (EXISTS (
              select  
                  (select student_id4 from students3)
                     as c0, 
                  ref_2.ttt as c1, 
                  subq_0.c0 as c2, 
                  subq_0.c1 as c3
                from 
                  students3 as ref_2
                where ref_2.ttt %
-- 1239627584
 ref_2.xxxxxxxx)) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           as c6
      from 
        (select  
              (select student_id3 from students)
                 as c0, 
              (select student_id3 from students)
                 as c1
            from 
              students as ref_0
                right join students3 as ref_1
                on (ref_0.student_id = ref_1.student_id4 )
            where (1=1)) as subq_0
      where subq_0.c0 is NULL) as subq_1
where case when (subq_1.c4 |
-- 237222584
 subq_1.c0) 
      and ((select ttt from students3)
           OR
-- 546997027
 coalesce(null,
          (select xxxxxxxx from students3)
            )) then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     <>
-- 1885328224
 (select ttt from students3)
    