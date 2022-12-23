select  
  (select student_id3 from students)
     as c0
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                ref_2.ttt as c1
              from 
                students3 as ref_2
              where (1=1)) then (select student_id3 from students)
             else (select student_id3 from students)
             end
           as c3, 
        subq_0.c0 as c4, 
        subq_0.c0 as c5, 
        subq_0.c0 as c6, 
        subq_0.c0 as c7, 
        subq_0.c0 as c8
      from 
        (select  
              (select student_id4 from students3)
                 as c0
            from 
              students as ref_0
                inner join students3 as ref_1
                on (ref_0.student_id =
-- 1010198530
 ref_0.student_id)
            where ref_0.student_id2 &
-- 1824378890
 ref_1.xxxxxxxx) as subq_0
      where null |
-- 1711499016
 case when subq_0.c0 |
-- 648594689
 subq_0.c0 then (select ttt from students3)
             else (select ttt from students3)
             end
          ) as subq_1
where YEARWEEK
-- 1517629959
(
    null,
    (select ttt from students3)
      ) ||
-- 2115367889
 subq_1.c5