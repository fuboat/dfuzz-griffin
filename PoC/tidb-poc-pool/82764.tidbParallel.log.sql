select  
  nullif((select student_id from students)
      ,
    (select student_id4 from students3)
      ) as c0, 
  subq_0.c13 as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  subq_0.c13 as c4, 
  subq_0.c0 as c5, 
  subq_0.c10 as c6, 
  subq_0.c1 as c7
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id3 as c5, 
          ref_0.student_id3 as c6, 
          (select student_id4 from students3)
             as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id2 as c10, 
          13 as c11, 
          ref_0.student_id3 as c12, 
          ref_0.student_id2 as c13, 
          ref_0.student_id as c14
        from 
          students as ref_0
        where (select ttt from students3)
             *
-- 1819544518
 ref_0.student_id3) as subq_0
    inner join (select  
            ref_1.student_id3 as c0
          from 
            students as ref_1
          where (1=1)) as subq_1
      left join (select  
            ref_2.xxxxxxxx as c0, 
            ref_2.xxxxxxxx as c1
          from 
            students3 as ref_2
          where (select ttt from students3)
               *
-- 102792423
 ref_2.xxxxxxxx) as subq_2
      on (subq_1.c0 &
-- 1926700989
 null)
    on ((select xxxxxxxx from students3)
           !=
-- 2114060442
 (select student_id from students)
          )
where subq_0.c9 *
-- 763460503
 VALUES
-- 1686634414
(
    subq_2.c0)