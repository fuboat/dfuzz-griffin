select  
  64 as c0, 
  subq_1.c0 as c1
from 
  (select  
        subq_0.c2 as c0, 
        subq_0.c1 as c1, 
        subq_0.c0 as c2, 
        subq_0.c2 as c3, 
        case when EXISTS (
            select  
                ref_3.student_id2 as c0, 
                ref_3.student_id3 as c1
              from 
                students as ref_3
              where null XOR
-- 269628531
 subq_0.c1) then (select student_id4 from students3)
             else (select student_id4 from students3)
             end
           as c4, 
        subq_0.c0 as c5, 
        subq_0.c1 as c6
      from 
        (select  
              ref_1.student_id2 as c0, 
              (select ttt from students3)
                 as c1, 
              ref_0.student_id3 as c2, 
              ref_0.student_id2 as c3
            from 
              students as ref_0
                inner join students as ref_1
                on (((select xxxxxxxx from students3)
                         >=
-- 1866606957
 null) 
                    and ((select xxxxxxxx from students3)
                         LIKE
-- 1836796313
 null))
            where EXISTS (
              select  
                  ref_0.student_id3 as c0, 
                  ref_1.student_id as c1
                from 
                  students3 as ref_2
                where ref_2.xxxxxxxx >
-- 1471184174
 ref_2.ttt)) as subq_0
      where subq_0.c1 is not NULL) as subq_1
where subq_1.c6 |
-- 462980205
 subq_1.c6