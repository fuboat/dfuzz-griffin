select  
  subq_0.c9 as c0
from 
  (select  
        ref_1.student_id2 as c0, 
        POWER
-- 862372072
(
          ref_1.student_id2,
          ref_0.student_id2) as c1, 
        ref_1.student_id as c2, 
        ref_1.student_id2 as c3, 
        ref_0.student_id3 as c4, 
        ref_0.student_id as c5, 
        ref_0.student_id3 as c6, 
        ref_1.student_id3 as c7, 
        pow
-- 875295031
(
          ref_1.student_id,
          (select ttt from students3)
            ) as c8, 
        ref_1.student_id3 as c9, 
        ref_0.student_id2 as c10, 
        (select student_id from students)
           as c11
      from 
        students as ref_0
          right join students as ref_1
          on (ref_0.student_id3 LIKE
-- 1503885238
 17)
      where ref_1.student_id3 is not NULL) as subq_0
where (subq_0.c1 <>
-- 2025187190
 case when 15 &&
-- 1610120709
 (select xxxxxxxx from students3)
           then case when VALUES
-- 332682669
(
            subq_0.c7) |
-- 1319041805
 null then null else null end
         else case when VALUES
-- 332682669
(
            subq_0.c7) |
-- 1319041805
 null then null else null end
         end
      ) 
  or (COMPRESS
-- 1569115921
(
      subq_0.c10) is NULL)