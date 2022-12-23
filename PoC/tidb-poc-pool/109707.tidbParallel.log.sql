select  
  ref_0.student_id2 as c0, 
  ref_1.student_id as c1, 
  ref_1.student_id2 as c2, 
  (select student_id3 from students)
     as c3, 
  ref_1.student_id2 as c4, 
  nullif(case when (1<>1) then ref_0.student_id else ref_0.student_id end
      ,
    BIN_TO_UUID
-- 1794292538
(
      (select xxxxxxxx from students3)
        ,
      coalesce(null,
        (select ttt from students3)
          ))) as c5, 
  ref_1.student_id as c6, 
  36 as c7, 
  29 as c8, 
  (select student_id3 from students)
     as c9, 
  ref_1.student_id as c10, 
  ref_1.student_id2 as c11
from 
  students as ref_0
    right join students as ref_1
    on (((ref_0.student_id XOR
-- 873524566
 (select ttt from students3)
              ) 
          and (null <>
-- 1237379107
 null)) 
        and ((select xxxxxxxx from students3)
             <>
-- 1943327684
 ref_1.student_id))
where case when (mod
-- 500786664
(
          null,
          case when ((1=1)) 
              or (ref_0.student_id3 LIKE
-- 1812282134
 null) then (select ttt from students3)
               else (select ttt from students3)
               end
            ) %
-- 1369133069
 VALUES
-- 1258718810
(
          ref_0.student_id)) 
      and (ref_1.student_id2 &
-- 1780695788
 ref_0.student_id) then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     >=
-- 777210498
 ref_1.student_id3