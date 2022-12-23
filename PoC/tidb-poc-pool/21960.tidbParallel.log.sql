select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id3 as c1
        from 
          students as ref_0
        where (1<>1)) as subq_0
    right join (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id as c1, 
          (select ttt from students3)
             as c2, 
          (select ttt from students3)
             as c3, 
          ref_1.student_id3 as c4, 
          ref_1.student_id2 as c5
        from 
          students as ref_1
        where (ref_1.student_id3 is NULL) 
          and (ref_1.student_id is NULL)) as subq_1
    on (subq_1.c3 MOD
-- 1586903190
 subq_1.c4)
where ((50 AND
-- 1144278050
 coalesce(subq_1.c4,
        subq_0.c0)) 
    or ((select student_id3 from students)
         is NULL)) 
  or (subq_1.c2 LIKE
-- 328298285
 case when VALUES
-- 925357509
(
          subq_1.c3) AND
-- 1387036159
 case when subq_1.c2 MOD
-- 1184214677
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      )