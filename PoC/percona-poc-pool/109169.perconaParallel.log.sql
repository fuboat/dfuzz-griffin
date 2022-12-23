select  
  subq_1.c0 as c0
from 
  (select  
        (select student_id4 from students3)
           as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        subq_0.c0 as c3, 
        (select student_id3 from students)
           as c4, 
        (select xxxxxxxx from students3)
           as c5, 
        subq_0.c0 as c6, 
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                subq_0.c0 as c1, 
                subq_0.c0 as c2, 
                ref_2.student_id as c3, 
                subq_0.c0 as c4, 
                ref_2.student_id3 as c5, 
                subq_0.c0 as c6, 
                ref_2.student_id3 as c7, 
                subq_0.c0 as c8, 
                subq_0.c0 as c9
              from 
                students as ref_2
              where (1=1)) then (select ttt from students3)
             else (select ttt from students3)
             end
           as c7, 
        subq_0.c0 as c8
      from 
        (select  
              (select student_id3 from students)
                 as c0
            from 
              students3 as ref_0
                inner join students as ref_1
                on (ref_1.student_id3 <
-- 1526370558
 ref_0.student_id4)
            where ref_1.student_id3 /
-- 380180934
 ref_0.ttt) as subq_0
      where (null =
-- 1188504798
 subq_0.c0) 
        or (subq_0.c0 is NULL)) as subq_1
where 68 *
-- 1583518296
 coalesce(case when ((1=1)) 
        and ((subq_1.c4 is NULL) 
          or (subq_1.c3 is not NULL)) then subq_1.c5 else subq_1.c5 end
      ,
    (select xxxxxxxx from students3)
      )