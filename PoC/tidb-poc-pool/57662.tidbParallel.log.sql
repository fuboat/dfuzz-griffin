select  
  ref_0.student_id2 as c0, 
  ref_1.student_id3 as c1, 
  ref_0.student_id2 as c2, 
  ref_1.student_id2 as c3, 
  19 as c4
from 
  students as ref_0
    right join students as ref_1
    on ((ref_0.student_id3 >=
-- 484784786
 (select ttt from students3)
            ) 
        or (null ^
-- 1173404700
 52))
where case when (null MOD
-- 1682613748
 ref_0.student_id2) 
      or (((select ttt from students3)
             <>
-- 423873964
 null) 
        and (TIME_FORMAT
-- 311664328
(
            (select xxxxxxxx from students3)
              ,
            ref_1.student_id3) <>
-- 2040718861
 (select xxxxxxxx from students3)
            )) then TO_DAYS
-- 1162908548
(
      case when (ref_0.student_id3 is NULL) 
          or ((select ttt from students3)
               XOR
-- 1305369615
 (select ttt from students3)
              ) then null else null end
        ) else TO_DAYS
-- 1162908548
(
      case when (ref_0.student_id3 is NULL) 
          or ((select ttt from students3)
               XOR
-- 1305369615
 (select ttt from students3)
              ) then null else null end
        ) end
     >=
-- 1083651148
 VALUES
-- 1741152161
(
    ref_0.student_id)