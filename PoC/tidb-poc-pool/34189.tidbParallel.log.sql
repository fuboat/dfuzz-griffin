select  
  ref_2.student_id2 as c0, 
  ref_2.student_id2 as c1, 
  ref_0.student_id as c2, 
  coalesce(FLOOR
-- 1292850339
(
      null),
    ref_2.student_id2) as c3, 
  ref_1.student_id as c4, 
  ref_0.student_id2 as c5, 
  ref_2.student_id3 as c6, 
  ref_1.student_id3 as c7
from 
  students as ref_0
      inner join students as ref_1
      on ((select xxxxxxxx from students3)
             /
-- 2112255763
 null)
    right join students as ref_2
    on ((ref_1.student_id2 >=
-- 1309383303
 ref_0.student_id3) 
        and (ref_0.student_id3 >
-- 1858721860
 null))
where case when case when (select ttt from students3)
             %
-- 608413784
 (select xxxxxxxx from students3)
             then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         XOR
-- 2069110699
 VALUES
-- 588965557
(
        ref_1.student_id3) then nullif((select xxxxxxxx from students3)
        ,
      case when (select ttt from students3)
             %
-- 608413784
 null then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ) else nullif((select xxxxxxxx from students3)
        ,
      case when (select ttt from students3)
             %
-- 608413784
 null then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ) end
     OR
-- 126107205
 LEFT
-- 1440934303
(
    ref_1.student_id2,
    ref_2.student_id3)