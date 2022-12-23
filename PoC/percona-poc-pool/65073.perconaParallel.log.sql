select  
  coalesce(subq_1.c3,
    st_contains
-- 1908601517
(
      case when subq_1.c6 OR
-- 782508786
 (select xxxxxxxx from students3)
             then null else null end
        ,
      case when subq_1.c0 is NULL then (select ttt from students3)
           else (select ttt from students3)
           end
        )) as c0
from 
  (select  
        subq_0.c10 as c0, 
        subq_0.c12 as c1, 
        subq_0.c13 as c2, 
        subq_0.c10 as c3, 
        subq_0.c10 as c4, 
        subq_0.c11 as c5, 
        subq_0.c4 as c6, 
        subq_0.c5 as c7, 
        subq_0.c8 as c8, 
        case when null &&
-- 2016100956
 (select ttt from students3)
               then case when EXISTS (
              select  
                  ref_2.xxxxxxxx as c0, 
                  ref_2.ttt as c1, 
                  ref_2.xxxxxxxx as c2
                from 
                  students3 as ref_2
                where (ref_2.xxxxxxxx *
-- 78505996
 ref_2.ttt) 
                  and (ref_2.xxxxxxxx <
-- 1376594975
 subq_0.c1)) then (select student_id2 from students)
               else (select student_id2 from students)
               end
             else case when EXISTS (
              select  
                  ref_2.xxxxxxxx as c0, 
                  ref_2.ttt as c1, 
                  ref_2.xxxxxxxx as c2
                from 
                  students3 as ref_2
                where (ref_2.xxxxxxxx *
-- 78505996
 ref_2.ttt) 
                  and (ref_2.xxxxxxxx <
-- 1376594975
 subq_0.c1)) then (select student_id2 from students)
               else (select student_id2 from students)
               end
             end
           as c9
      from 
        (select  
              ref_1.student_id2 as c0, 
              (select student_id3 from students)
                 as c1, 
              ref_1.student_id2 as c2, 
              ref_1.student_id as c3, 
              ref_1.student_id2 as c4, 
              ref_0.student_id as c5, 
              ref_0.student_id as c6, 
              ref_1.student_id as c7, 
              ref_1.student_id as c8, 
              ref_1.student_id as c9, 
              ref_1.student_id3 as c10, 
              ref_1.student_id3 as c11, 
              ref_0.student_id3 as c12, 
              ref_1.student_id2 as c13
            from 
              students as ref_0
                right join students as ref_1
                on (ref_0.student_id = ref_1.student_id )
            where ref_0.student_id3 is NULL) as subq_0
      where null ^
-- 86314414
 subq_0.c1) as subq_1
where subq_1.c3 is NULL