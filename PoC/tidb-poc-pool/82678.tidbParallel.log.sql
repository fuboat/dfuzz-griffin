select  
  (select student_id3 from students)
     as c0, 
  subq_0.c1 as c1, 
  coalesce(ref_0.student_id,
    ref_0.student_id3) as c2, 
  subq_0.c1 as c3, 
  ref_0.student_id2 as c4
from 
  students as ref_0
    left join (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id2 as c1
        from 
          students as ref_1
        where ref_1.student_id3 MOD
-- 990608995
 ref_1.student_id2) as subq_0
    on (TIME_FORMAT
-- 2145013598
(
          null,
          (select ttt from students3)
            ) ^
-- 799009241
 null)
where ((nullif(case when subq_0.c0 /
-- 1197882164
 subq_0.c1 then null else null end
          ,
        MOD
-- 1700833386
(
          case when 10 is not NULL then null else null end
            ,
          (select ttt from students3)
            )) <=
-- 1117830110
 (select ttt from students3)
        ) 
    or ((((1<>1)) 
        and ((select xxxxxxxx from students3)
             >=
-- 557867750
 null)) 
      or (VALUES
-- 1677930180
(
          ref_0.student_id3) >=
-- 533484833
 ref_0.student_id3))) 
  and ((ref_0.student_id2 &
-- 613418791
 nullif((select xxxxxxxx from students3)
          ,
        null)) 
    or ((1=1)))