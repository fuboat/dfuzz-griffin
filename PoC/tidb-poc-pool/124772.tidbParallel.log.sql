select  
  nullif(subq_1.c0,
    subq_1.c0) as c0, 
  subq_1.c0 as c1, 
  nullif(39,
    (select student_id from students)
      ) as c2
from 
  (select  
        case when (1=1) then subq_0.c9 else subq_0.c9 end
           as c0
      from 
        students as ref_0
          left join (select  
                31 as c0, 
                ref_1.ttt as c1, 
                ref_1.xxxxxxxx as c2, 
                ref_1.xxxxxxxx as c3, 
                ref_1.xxxxxxxx as c4, 
                ref_1.ttt as c5, 
                ref_1.xxxxxxxx as c6, 
                ref_1.student_id4 as c7, 
                ref_1.ttt as c8, 
                ref_1.xxxxxxxx as c9, 
                ref_1.ttt as c10, 
                ref_1.ttt as c11, 
                ref_1.xxxxxxxx as c12, 
                ref_1.xxxxxxxx as c13, 
                73 as c14, 
                ref_1.student_id4 as c15, 
                ref_1.student_id4 as c16
              from 
                students3 as ref_1
              where ref_1.xxxxxxxx ^
-- 802205057
 ref_1.student_id4) as subq_0
          on (ref_0.student_id3 ^
-- 1204275569
 subq_0.c16)
      where subq_0.c8 ||
-- 1344593499
 VALUES
-- 917073764
(
          ref_0.student_id3)) as subq_1
where YEARWEEK
-- 626138954
(
    subq_1.c0,
    null) MOD
-- 2416949
 nullif((select ttt from students3)
      ,
    case when null <
-- 706043324
 IS_UUID
-- 1682367563
(
          subq_1.c0) then (select ttt from students3)
         else (select ttt from students3)
         end
      )