select  
  subq_1.c1 as c0, 
  subq_1.c1 as c1, 
  (select student_id4 from students3)
     as c2, 
  subq_1.c1 as c3
from 
  (select  
        subq_0.c2 as c0, 
        (select ttt from students3)
           as c1, 
        st_multipolygonfromtext
-- 1224510131
(
          case when EXISTS (
              select  
                  (select xxxxxxxx from students3)
                     as c0, 
                  ref_1.student_id2 as c1, 
                  67 as c2, 
                  ref_1.student_id as c3, 
                  subq_0.c1 as c4, 
                  ref_1.student_id as c5, 
                  ref_1.student_id3 as c6, 
                  ref_1.student_id2 as c7
                from 
                  students as ref_1
                where 18 is NULL) then (select ttt from students3)
               else (select ttt from students3)
               end
            ) as c2, 
        coalesce(subq_0.c0,
          60) as c3
      from 
        (select  
              ref_0.student_id2 as c0, 
              (select xxxxxxxx from students3)
                 as c1, 
              ref_0.student_id as c2
            from 
              students as ref_0
            where ref_0.student_id <>
-- 542982901
 null) as subq_0
      where subq_0.c0 &
-- 512517803
 subq_0.c1) as subq_1
where subq_1.c0 >=
-- 1058738965
 subq_1.c3