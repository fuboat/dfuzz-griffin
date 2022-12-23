select  
  subq_1.c3 as c0
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c1 as c1, 
        subq_0.c0 as c2, 
        case when subq_0.c1 is NULL then subq_0.c1 else subq_0.c1 end
           as c3, 
        subq_0.c0 as c4, 
        UNCOMPRESS
-- 438845312
(
          case when EXISTS (
              select  
                  ref_3.xxxxxxxx as c0, 
                  subq_0.c0 as c1, 
                  98 as c2, 
                  ref_3.xxxxxxxx as c3, 
                  subq_0.c0 as c4, 
                  subq_0.c0 as c5, 
                  (select student_id from students)
                     as c6, 
                  88 as c7, 
                  subq_0.c0 as c8, 
                  ref_3.xxxxxxxx as c9, 
                  subq_0.c0 as c10, 
                  ref_3.ttt as c11, 
                  subq_0.c0 as c12, 
                  ref_3.ttt as c13
                from 
                  students3 as ref_3
                where ref_3.ttt is not NULL) then (select ttt from students3)
               else (select ttt from students3)
               end
            ) as c5, 
        subq_0.c0 as c6, 
        subq_0.c0 as c7
      from 
        (select  
              (select student_id3 from students)
                 as c0, 
              62 as c1
            from 
              students as ref_0
            where (EXISTS (
                select  
                    ref_1.student_id4 as c0, 
                    ref_1.student_id4 as c1, 
                    ref_0.student_id2 as c2, 
                    ref_0.student_id2 as c3, 
                    ref_1.student_id4 as c4, 
                    (select xxxxxxxx from students3)
                       as c5, 
                    ref_0.student_id as c6, 
                    ref_1.xxxxxxxx as c7, 
                    ref_1.ttt as c8, 
                    (select student_id2 from students)
                       as c9, 
                    ref_0.student_id3 as c10
                  from 
                    students3 as ref_1
                  where 50 is NULL)) 
              and (((1<>1)) 
                or (((ref_0.student_id is NULL) 
                    and ((ref_0.student_id &
-- 756554689
 null) 
                      or (ref_0.student_id2 <=
-- 1124976465
 (select ttt from students3)
                          ))) 
                  or (EXISTS (
                    select  
                        ref_2.student_id4 as c0, 
                        ref_0.student_id as c1, 
                        ref_2.ttt as c2, 
                        ref_2.ttt as c3, 
                        ref_2.student_id4 as c4, 
                        ref_2.ttt as c5, 
                        ref_2.ttt as c6, 
                        ref_2.ttt as c7, 
                        ref_0.student_id2 as c8, 
                        ref_2.xxxxxxxx as c9, 
                        ref_2.xxxxxxxx as c10
                      from 
                        students3 as ref_2
                      where ref_0.student_id3 <>
-- 381957364
 ref_2.ttt))))) as subq_0
      where subq_0.c0 is NULL) as subq_1
where null /
-- 505312203
 subq_1.c0