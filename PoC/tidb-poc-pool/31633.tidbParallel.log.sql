select  
  DAYOFYEAR
-- 1935718902
(
    subq_0.c1) as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  case when subq_0.c0 /
-- 1312033081
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
     as c5, 
  subq_0.c1 as c6
from 
  (select  
        ref_3.student_id as c0, 
        WEEK
-- 191860517
(
          ref_0.student_id2,
          ref_0.student_id2) as c1
      from 
        students as ref_0
          right join students3 as ref_1
            inner join students as ref_2
              inner join students as ref_3
              on (ref_2.student_id3 = ref_3.student_id )
            on (ref_2.student_id2 is not NULL)
          on (ref_1.ttt is NULL)
      where ref_1.xxxxxxxx ^
-- 1187070491
 ref_1.ttt) as subq_0
where nullif(VALUES
-- 1741152161
(
      subq_0.c0),
    17) *
-- 1630692812
 case when ((subq_0.c0 <
-- 1706790001
 subq_0.c1) 
        or (case when subq_0.c1 >=
-- 1701169957
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
             ||
-- 1148917313
 subq_0.c0)) 
      and (null =
-- 1494041167
 (select ttt from students3)
          ) then null else null end
    