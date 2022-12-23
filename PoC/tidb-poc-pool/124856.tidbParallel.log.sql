select  
  DAYOFYEAR
-- 1408960629
(
    ref_0.student_id3) as c0, 
  ref_0.student_id as c1, 
  (select xxxxxxxx from students3)
     as c2, 
  ref_0.student_id2 as c3, 
  ref_0.student_id as c4, 
  subq_0.c1 as c5
from 
  students as ref_0
    right join (select  
          ref_1.student_id as c0, 
          ref_1.student_id2 as c1
        from 
          students as ref_1
        where null >=
-- 255789528
 ref_1.student_id3) as subq_0
    on (ref_0.student_id = subq_0.c0 )
where case when ((ref_0.student_id |
-- 272020127
 null) 
        and (85 is NULL)) 
      or (null |
-- 1543324176
 subq_0.c1) then coalesce((select xxxxxxxx from students3)
        ,
      VALUES
-- 962564682
(
        ref_0.student_id3)) else coalesce((select xxxxxxxx from students3)
        ,
      VALUES
-- 962564682
(
        ref_0.student_id3)) end
     MOD
-- 1010528946
 ref_0.student_id