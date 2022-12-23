select  
  ref_0.student_id as c0, 
  ref_0.student_id2 as c1, 
  subq_0.c2 as c2, 
  nullif(subq_0.c0,
    97) as c3, 
  YEARWEEK
-- 1386847845
(
    (select xxxxxxxx from students3)
      ,
    ref_0.student_id3) as c4, 
  subq_0.c0 as c5, 
  (select student_id2 from students)
     as c6, 
  ref_0.student_id2 as c7, 
  case when subq_0.c1 %
-- 149798315
 subq_0.c2 then ref_0.student_id else ref_0.student_id end
     as c8, 
  ref_0.student_id3 as c9, 
  INTERVAL
-- 1249152986
(
    4,
    RTRIM
-- 702622777
(
      (select xxxxxxxx from students3)
        )) as c10, 
  ref_0.student_id2 as c11, 
  ref_0.student_id3 as c12, 
  subq_0.c1 as c13, 
  subq_0.c2 as c14, 
  ref_0.student_id3 as c15, 
  subq_0.c1 as c16
from 
  students as ref_0
    right join (select  
          ref_1.student_id4 as c0, 
          ref_1.student_id4 as c1, 
          ref_1.ttt as c2
        from 
          students3 as ref_1
        where (select student_id from students)
             %
-- 149798315
 ref_1.ttt) as subq_0
    on (ref_0.student_id3 <>
-- 2025187190
 (select student_id from students)
          )
where case when (1<>1) then case when ref_0.student_id3 =
-- 2001229904
 coalesce(ref_0.student_id3,
          ref_0.student_id2) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       else case when ref_0.student_id3 =
-- 2001229904
 coalesce(ref_0.student_id3,
          ref_0.student_id2) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       end
     >=
-- 501772890
 case when nullif((select xxxxxxxx from students3)
          ,
        ASIN
-- 1979015720
(
          subq_0.c2)) OR
-- 1505193512
 case when ((1<>1)) 
          and (ref_0.student_id3 AND
-- 1671294892
 subq_0.c0) then null else null end
         then VALUES
-- 1028676782
(
      ref_0.student_id) else VALUES
-- 1028676782
(
      ref_0.student_id) end
    