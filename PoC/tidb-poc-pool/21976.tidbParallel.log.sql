select  
  (select student_id2 from students)
     as c0, 
  subq_0.c2 as c1, 
  degrees
-- 2020940087
(
    subq_0.c4) as c2, 
  subq_0.c0 as c3, 
  (select student_id4 from students3)
     as c4, 
  subq_0.c7 as c5, 
  case when subq_0.c6 AND
-- 1395132002
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
     as c6, 
  subq_0.c0 as c7, 
  subq_0.c3 as c8, 
  nullif(subq_0.c6,
    subq_0.c7) as c9, 
  (select xxxxxxxx from students3)
     as c10, 
  subq_0.c4 as c11, 
  (select student_id2 from students)
     as c12, 
  OCT
-- 889575205
(
    subq_0.c4) as c13, 
  case when (1<>1) then case when subq_0.c6 MOD
-- 1707056552
 GREATEST
-- 1961415139
(
          (select xxxxxxxx from students3)
            ,
          subq_0.c2) then case when subq_0.c4 <=
-- 1346811305
 subq_0.c2 then subq_0.c7 else subq_0.c7 end
         else case when subq_0.c4 <=
-- 1346811305
 subq_0.c2 then subq_0.c7 else subq_0.c7 end
         end
       else case when subq_0.c6 MOD
-- 1707056552
 GREATEST
-- 1961415139
(
          (select xxxxxxxx from students3)
            ,
          subq_0.c2) then case when subq_0.c4 <=
-- 1346811305
 subq_0.c2 then subq_0.c7 else subq_0.c7 end
         else case when subq_0.c4 <=
-- 1346811305
 subq_0.c2 then subq_0.c7 else subq_0.c7 end
         end
       end
     as c14, 
  subq_0.c0 as c15, 
  subq_0.c3 as c16, 
  subq_0.c0 as c17, 
  CONCAT_WS
-- 1390865725
(
    subq_0.c1,
    subq_0.c2) as c18, 
  subq_0.c7 as c19, 
  (select student_id2 from students)
     as c20, 
  34 as c21, 
  subq_0.c5 as c22, 
  subq_0.c3 as c23, 
  subq_0.c6 as c24
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_1.student_id4 as c1, 
        ref_0.student_id4 as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_0.ttt as c4, 
        ref_1.student_id4 as c5, 
        ref_1.xxxxxxxx as c6, 
        ref_1.xxxxxxxx as c7
      from 
        students3 as ref_0
          right join students3 as ref_1
          on (ref_1.ttt is not NULL)
      where ((ref_1.student_id4 <>
-- 588219756
 ref_1.xxxxxxxx) 
          or (ref_0.student_id4 LIKE
-- 70636429
 ref_0.ttt)) 
        or (((ref_0.student_id4 is not NULL) 
            or ((1=1))) 
          or ((ref_1.xxxxxxxx is NULL) 
            and (((1=1)) 
              and (ref_1.xxxxxxxx is not NULL))))) as subq_0
where DATEDIFF
-- 266222407
(
    subq_0.c4,
    VALUES
-- 311524657
(
      subq_0.c2)) =
-- 195740084
 subq_0.c4