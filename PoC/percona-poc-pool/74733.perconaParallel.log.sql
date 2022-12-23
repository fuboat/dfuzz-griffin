select  
  subq_1.c9 as c0, 
  subq_1.c4 as c1
from 
  (select  
        subq_0.c2 as c0, 
        subq_0.c1 as c1, 
        case when EXISTS (
            select  
                subq_0.c3 as c0, 
                ref_2.student_id2 as c1, 
                ref_2.student_id3 as c2, 
                subq_0.c3 as c3, 
                subq_0.c2 as c4
              from 
                students as ref_2
              where (1<>1)) then 92 else 92 end
           as c2, 
        subq_0.c0 as c3, 
        subq_0.c1 as c4, 
        subq_0.c3 as c5, 
        subq_0.c2 as c6, 
        subq_0.c3 as c7, 
        subq_0.c2 as c8, 
        subq_0.c1 as c9
      from 
        (select  
              ref_1.ttt as c0, 
              ref_0.student_id4 as c1, 
              (select student_id4 from students3)
                 as c2, 
              (select xxxxxxxx from students3)
                 as c3
            from 
              students3 as ref_0
                inner join students3 as ref_1
                on (ref_0.student_id4 !=
-- 867528957
 ref_0.ttt)
            where (ref_0.xxxxxxxx =
-- 934684666
 ref_0.student_id4) 
              or (ref_0.student_id4 is not NULL)) as subq_0
      where EXISTS (
        select  
            subq_0.c1 as c0, 
            ref_3.student_id2 as c1, 
            subq_0.c0 as c2, 
            subq_0.c2 as c3, 
            subq_0.c0 as c4, 
            ref_3.student_id3 as c5, 
            subq_0.c2 as c6, 
            ref_3.student_id as c7, 
            ref_3.student_id2 as c8, 
            ref_3.student_id as c9
          from 
            students as ref_3
          where (select ttt from students3)
               XOR
-- 1451013245
 subq_0.c2)) as subq_1
where (subq_1.c6 OR
-- 762540204
 subq_1.c3) 
  or (subq_1.c7 is NULL)