select  
  subq_1.c5 as c0, 
  subq_1.c1 as c1, 
  subq_1.c11 as c2
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c3 as c1, 
        subq_0.c2 as c2, 
        subq_0.c3 as c3, 
        subq_0.c0 as c4, 
        subq_0.c3 as c5, 
        subq_0.c0 as c6, 
        subq_0.c1 as c7, 
        subq_0.c4 as c8, 
        subq_0.c3 as c9, 
        (select xxxxxxxx from students3)
           as c10, 
        subq_0.c3 as c11, 
        case when EXISTS (
            select  
                92 as c0, 
                ref_1.xxxxxxxx as c1
              from 
                students3 as ref_1
              where subq_0.c2 XOR
-- 1498921849
 ref_1.ttt) then 13 else 13 end
           as c12
      from 
        (select  
              ref_0.student_id as c0, 
              ref_0.student_id2 as c1, 
              (select xxxxxxxx from students3)
                 as c2, 
              ref_0.student_id2 as c3, 
              ref_0.student_id3 as c4
            from 
              students as ref_0
            where ref_0.student_id2 &
-- 1923277578
 (select ttt from students3)
                ) as subq_0
      where ((1=1)) 
        and (subq_0.c2 =
-- 1513785815
 subq_0.c4)) as subq_1
where (subq_1.c5 is not NULL) 
  or (subq_1.c4 *
-- 1597833693
 subq_1.c2)