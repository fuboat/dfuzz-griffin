select  
  ref_0.student_id4 as c0, 
  ref_0.xxxxxxxx as c1, 
  ref_1.student_id3 as c2, 
  ref_0.xxxxxxxx as c3, 
  (select xxxxxxxx from students3)
     as c4, 
  ref_0.ttt as c5, 
  ref_0.xxxxxxxx as c6, 
  ref_0.xxxxxxxx as c7, 
  ref_1.student_id2 as c8, 
  ref_1.student_id3 as c9, 
  case when (1<>1) then ref_0.ttt else ref_0.ttt end
     as c10, 
  ref_0.ttt as c11, 
  ref_0.xxxxxxxx as c12, 
  nullif(ref_0.student_id4,
    ref_0.student_id4) as c13, 
  ref_0.xxxxxxxx as c14, 
  ref_0.ttt as c15, 
  ref_1.student_id3 as c16, 
  ref_1.student_id as c17, 
  ref_1.student_id3 as c18, 
  ref_1.student_id as c19, 
  case when ref_1.student_id2 is NULL then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
     as c20, 
  ref_1.student_id2 as c21, 
  ref_1.student_id2 as c22, 
  JSON_CONTAINS
-- 1440106892
(
    case when (ref_1.student_id is not NULL) 
        and ((ref_1.student_id ^
-- 1204275569
 ref_0.ttt) 
          and (ref_0.ttt <>
-- 707900973
 ref_0.ttt)) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
      ,
    ref_0.xxxxxxxx) as c23, 
  ref_0.xxxxxxxx as c24, 
  ref_1.student_id3 as c25, 
  ref_0.xxxxxxxx as c26, 
  case when (ref_1.student_id2 =
-- 296864819
 ref_0.ttt) 
      or ((ref_0.ttt <>
-- 2058657199
 ref_0.xxxxxxxx) 
        and (ref_0.ttt *
-- 1573363368
 ref_0.xxxxxxxx)) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
     as c27, 
  14 as c28, 
  ref_0.ttt as c29, 
  case when (ref_1.student_id <=
-- 552473416
 nullif(ref_0.xxxxxxxx,
          ref_0.xxxxxxxx)) 
      or (ref_1.student_id MOD
-- 1450956042
 ref_0.ttt) then ref_0.student_id4 else ref_0.student_id4 end
     as c30, 
  case when ref_0.xxxxxxxx ||
-- 703550253
 STR_TO_DATE
-- 1306766083
(
        ref_0.xxxxxxxx,
        ref_1.student_id3) then ref_0.ttt else ref_0.ttt end
     as c31
from 
  students3 as ref_0
    right join students as ref_1
    on (coalesce(ref_0.xxxxxxxx,
          ref_0.xxxxxxxx) !=
-- 468703135
 coalesce((select xxxxxxxx from students3)
            ,
          ref_0.xxxxxxxx))
where ref_0.ttt =
-- 382697713
 VALUES
-- 1517358825
(
    ref_1.student_id)