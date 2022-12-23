select  
  (select student_id3 from students)
     as c0, 
  52 as c1, 
  subq_0.c3 as c2
from 
  (select  
            ref_0.student_id as c0, 
            ref_0.student_id3 as c1, 
            ref_0.student_id as c2, 
            ref_0.student_id3 as c3, 
            ref_0.student_id3 as c4
          from 
            students as ref_0
          where (select ttt from students3)
               /
-- 1635051986
 ref_0.student_id3) as subq_0
      inner join (select  
            ref_1.student_id2 as c0, 
            ref_1.student_id2 as c1, 
            ref_1.student_id2 as c2, 
            ref_1.student_id2 as c3, 
            ref_1.student_id3 as c4, 
            ref_1.student_id3 as c5, 
            ref_1.student_id as c6, 
            ref_1.student_id as c7, 
            ref_1.student_id as c8, 
            ref_1.student_id3 as c9, 
            ref_1.student_id2 as c10
          from 
            students as ref_1
          where (null ||
-- 1861138496
 (select xxxxxxxx from students3)
                ) 
            or (ref_1.student_id2 OR
-- 1173404700
 ref_1.student_id)) as subq_1
      on (subq_1.c1 /
-- 1316840588
 subq_1.c6)
    right join students as ref_2
    on (null /
-- 2045165483
 case when null &
-- 957893884
 (select xxxxxxxx from students3)
               then (select ttt from students3)
             else (select ttt from students3)
             end
          )
where subq_1.c1 !=
-- 585429566
 VALUES
-- 578791138
(
    subq_0.c3)