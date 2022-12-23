select  
  subq_1.c11 as c0
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c1 as c1, 
        (select xxxxxxxx from students3)
           as c2, 
        atan2
-- 470318210
(
          null,
          case when EXISTS (
              select  
                  70 as c0, 
                  subq_0.c1 as c1, 
                  subq_0.c0 as c2, 
                  ref_1.student_id2 as c3, 
                  subq_0.c0 as c4, 
                  (select student_id2 from students)
                     as c5, 
                  subq_0.c1 as c6, 
                  subq_0.c0 as c7, 
                  ref_1.student_id2 as c8, 
                  ref_1.student_id2 as c9, 
                  ref_1.student_id as c10
                from 
                  students as ref_1
                where (1<>1)) then null else null end
            ) as c3, 
        subq_0.c1 as c4, 
        (select student_id2 from students)
           as c5, 
        subq_0.c0 as c6, 
        subq_0.c1 as c7, 
        subq_0.c0 as c8, 
        subq_0.c0 as c9, 
        subq_0.c0 as c10, 
        subq_0.c0 as c11, 
        subq_0.c1 as c12, 
        24 as c13
      from 
        (select  
              (select student_id from students)
                 as c0, 
              (select student_id3 from students)
                 as c1
            from 
              students3 as ref_0
            where ref_0.student_id4 /
-- 411242902
 ref_0.ttt) as subq_0
      where EXISTS (
        select  
            subq_0.c0 as c0, 
            ref_2.student_id as c1, 
            ref_3.student_id as c2, 
            ref_3.student_id as c3
          from 
            students as ref_2
              inner join students as ref_3
              on ((select xxxxxxxx from students3)
                     MOD
-- 401869499
 ref_3.student_id)
          where (((select ttt from students3)
                   <=
-- 635913431
 (select ttt from students3)
                  ) 
              or (null <>
-- 1747908678
 ref_2.student_id2)) 
            and ((select xxxxxxxx from students3)
                 LIKE
-- 1716503854
 (select xxxxxxxx from students3)
                ))) as subq_1
where (null LIKE
-- 848435540
 subq_1.c12) 
  and (null XOR
-- 554486630
 (select ttt from students3)
      )