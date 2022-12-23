select  
  subq_1.c4 as c0, 
  (select student_id4 from students3)
     as c1, 
  coalesce(subq_1.c0,
    subq_2.c0) as c2, 
  subq_0.c0 as c3
from 
  students as ref_0
      inner join (select  
            ref_2.student_id3 as c0
          from 
            students3 as ref_1
              right join students as ref_2
              on (ref_1.xxxxxxxx &&
-- 631704567
 ref_1.student_id4)
          where ref_1.ttt <>
-- 707900973
 ref_2.student_id3) as subq_0
      on (ref_0.student_id3 = subq_0.c0 )
    inner join (select  
            ref_3.student_id2 as c0, 
            ref_3.student_id3 as c1, 
            ref_3.student_id as c2, 
            ref_3.student_id2 as c3, 
            ref_3.student_id2 as c4
          from 
            students as ref_3
          where null LIKE
-- 402903177
 ref_3.student_id2) as subq_1
      right join (select  
            ref_4.student_id3 as c0, 
            ref_4.student_id3 as c1
          from 
            students as ref_4
          where ref_4.student_id3 ^
-- 773319847
 (select student_id from students)
              ) as subq_2
      on (nullif((select xxxxxxxx from students3)
              ,
            (select xxxxxxxx from students3)
              ) is not NULL)
    on (ref_0.student_id3 = subq_2.c0 )
where case when subq_1.c3 is NULL then (select ttt from students3)
       else (select ttt from students3)
       end
     OR
-- 1297893529
 VALUES
-- 1716727459
(
    subq_2.c0)