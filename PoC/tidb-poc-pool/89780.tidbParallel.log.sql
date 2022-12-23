select  
  ref_2.xxxxxxxx as c0, 
  ref_0.student_id2 as c1, 
  (select student_id3 from students)
     as c2, 
  BIN_TO_UUID
-- 1477689605
(
    ref_2.xxxxxxxx) as c3, 
  nullif(coalesce(case when (ref_2.student_id4 OR
-- 1682408478
 ref_1.xxxxxxxx) 
          or ((1=1)) then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
        ,
      null),
    ref_1.xxxxxxxx) as c4, 
  ref_0.student_id3 as c5, 
  case when (ref_2.ttt &&
-- 110293630
 ref_2.xxxxxxxx) 
      or ((1<>1)) then ref_1.ttt else ref_1.ttt end
     as c6, 
  46 as c7, 
  ref_2.xxxxxxxx as c8, 
  acos
-- 373970336
(
    ref_1.ttt) as c9, 
  subq_0.c3 as c10, 
  UUID_TO_BIN
-- 1746663006
(
    subq_0.c0,
    ref_0.student_id) as c11
from 
  students as ref_0
        left join students3 as ref_1
        on (ref_1.ttt MOD
-- 354755951
 ref_1.xxxxxxxx)
      inner join students3 as ref_2
      on (ref_2.ttt &
-- 1682965508
 ref_1.ttt)
    left join (select  
          ref_3.student_id3 as c0, 
          ref_3.student_id2 as c1, 
          ref_3.student_id2 as c2, 
          ref_3.student_id2 as c3
        from 
          students as ref_3
        where ref_3.student_id2 is NULL) as subq_0
    on ((1<>1))
where (VALUES
-- 596521820
(
      ref_1.xxxxxxxx) OR
-- 1888512813
 subq_0.c2) 
  or ((1=1))