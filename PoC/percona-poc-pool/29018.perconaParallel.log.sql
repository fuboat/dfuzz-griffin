select  
  subq_1.c1 as c0
from 
  (select  
        subq_0.c7 as c0, 
        subq_0.c4 as c1, 
        case when ((select xxxxxxxx from students3)
                 ||
-- 220936432
 (select ttt from students3)
                ) 
            or (EXISTS (
              select  
                  subq_0.c1 as c0, 
                  ref_1.student_id4 as c1, 
                  (select ttt from students3)
                     as c2, 
                  subq_0.c2 as c3
                from 
                  students3 as ref_1
                where ref_1.ttt &
-- 202744638
 ref_1.xxxxxxxx)) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           as c2, 
        subq_0.c5 as c3, 
        subq_0.c7 as c4, 
        subq_0.c2 as c5, 
        94 as c6, 
        subq_0.c6 as c7
      from 
        (select  
              ref_0.student_id3 as c0, 
              59 as c1, 
              (select xxxxxxxx from students3)
                 as c2, 
              ref_0.student_id3 as c3, 
              ref_0.student_id as c4, 
              ref_0.student_id2 as c5, 
              ref_0.student_id as c6, 
              ref_0.student_id as c7
            from 
              students as ref_0
            where ref_0.student_id2 is NULL) as subq_0
      where (1<>1)) as subq_1
where subq_1.c5 MOD
-- 1091223712
 case when subq_1.c5 ||
-- 289318866
 subq_1.c5 then (select student_id from students)
       else (select student_id from students)
       end
    