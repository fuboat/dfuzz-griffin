select  
  ref_1.student_id as c0, 
  ref_1.student_id2 as c1, 
  ref_1.student_id2 as c2, 
  subq_0.c3 as c3, 
  TO_SECONDS
-- 1058144308
(
    ref_1.student_id3) as c4, 
  COMPRESS
-- 718171880
(
    case when (select ttt from students3)
           *
-- 1941754140
 ref_1.student_id2 then (select ttt from students3)
         else (select ttt from students3)
         end
      ) as c5, 
  ref_1.student_id2 as c6
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id as c4
        from 
          students as ref_0
        where ((1=1)) 
          or ((select xxxxxxxx from students3)
               <
-- 1635051986
 ref_0.student_id3)) as subq_0
    right join students as ref_1
    on (ref_1.student_id2 is not NULL)
where (select xxxxxxxx from students3)
     <>
-- 146988668
 nullif(case when (1<>1) then case when ref_1.student_id3 is NULL then null else null end
         else case when ref_1.student_id3 is NULL then null else null end
         end
      ,
    coalesce(case when (select ttt from students3)
             MOD
-- 842217685
 subq_0.c3 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      VALUES
-- 943639044
(
        subq_0.c1)))