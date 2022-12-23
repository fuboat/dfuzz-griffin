select  
  subq_1.c0 as c0
from 
  (select  
        subq_0.c0 as c0, 
        case when EXISTS (
            select  
                ref_5.student_id3 as c0, 
                (select xxxxxxxx from students3)
                   as c1, 
                (select student_id3 from students)
                   as c2, 
                subq_0.c1 as c3, 
                (select ttt from students3)
                   as c4, 
                77 as c5
              from 
                students as ref_5
              where 58 is NULL) then (select student_id from students)
             else (select student_id from students)
             end
           as c1, 
        subq_0.c1 as c2, 
        subq_0.c1 as c3, 
        subq_0.c0 as c4, 
        subq_0.c1 as c5, 
        (select student_id from students)
           as c6
      from 
        (select  
              ref_0.ttt as c0, 
              (select ttt from students3)
                 as c1
            from 
              students3 as ref_0
                  inner join students3 as ref_1
                  on (ref_0.ttt is NULL)
                inner join students as ref_2
                on (EXISTS (
                    select  
                        ref_0.ttt as c0, 
                        ref_0.xxxxxxxx as c1, 
                        ref_0.ttt as c2, 
                        ref_2.student_id2 as c3, 
                        ref_2.student_id3 as c4, 
                        ref_0.student_id4 as c5, 
                        ref_0.ttt as c6, 
                        ref_3.student_id2 as c7, 
                        ref_1.student_id4 as c8, 
                        ref_1.xxxxxxxx as c9, 
                        (select student_id4 from students3)
                           as c10
                      from 
                        students as ref_3
                      where (ref_0.xxxxxxxx OR
-- 2044609770
 ref_0.xxxxxxxx) 
                        and ((ref_0.ttt !=
-- 100706781
 ref_3.student_id2) 
                          and ((1=1)))))
            where EXISTS (
              select  
                  ref_1.ttt as c0, 
                  ref_1.student_id4 as c1, 
                  ref_4.student_id2 as c2
                from 
                  students as ref_4
                where ref_0.ttt <=
-- 1218629920
 ref_2.student_id)) as subq_0
      where (select xxxxxxxx from students3)
           &&
-- 304084323
 null) as subq_1
where subq_1.c5 is NULL