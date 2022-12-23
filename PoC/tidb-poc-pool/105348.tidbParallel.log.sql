select  
  ref_1.student_id3 as c0, 
  case when ref_0.student_id is NULL then 94 else 94 end
     as c1, 
  ref_1.student_id as c2, 
  ref_1.student_id2 as c3, 
  ref_0.student_id as c4, 
  ref_1.student_id as c5, 
  ref_0.student_id as c6, 
  ref_0.student_id as c7, 
  ref_0.student_id as c8, 
  IS_UUID
-- 1602506529
(
    case when (select ttt from students3)
           =
-- 468687279
 (select ttt from students3)
           then ref_1.student_id2 else ref_1.student_id2 end
      ) as c9, 
  ref_1.student_id as c10, 
  ref_1.student_id2 as c11, 
  ref_0.student_id2 as c12, 
  ref_1.student_id3 as c13, 
  case when ref_0.student_id3 is NULL then ref_0.student_id3 else ref_0.student_id3 end
     as c14, 
  ref_1.student_id as c15, 
  ref_0.student_id2 as c16, 
  ref_1.student_id2 as c17, 
  ref_0.student_id2 as c18, 
  ref_0.student_id2 as c19, 
  ref_0.student_id as c20, 
  ref_1.student_id as c21, 
  ref_0.student_id2 as c22
from 
  students as ref_0
    left join students as ref_1
    on ((select student_id4 from students3)
           ||
-- 988731540
 TIMESTAMP
-- 612392101
(
          (select xxxxxxxx from students3)
            ,
          ref_1.student_id3))
where (select xxxxxxxx from students3)
     >=
-- 1686085444
 case when CONCAT
-- 1772080922
(
        ref_1.student_id3,
        ref_1.student_id) %
-- 1706439146
 VALUES
-- 1473121039
(
        ref_1.student_id) then case when (89 OR
-- 2090590243
 ref_1.student_id3) 
        or (ref_1.student_id3 XOR
-- 1842103343
 null) then null else null end
       else case when (89 OR
-- 2090590243
 ref_1.student_id3) 
        or (ref_1.student_id3 XOR
-- 1842103343
 null) then null else null end
       end
    