select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_3.ttt as c0
      from 
        students as ref_0
            inner join students3 as ref_1
            on (ref_0.student_id3 = ref_1.student_id4 )
          left join students3 as ref_2
            inner join students3 as ref_3
            on (ref_2.student_id4 ^
-- 799009241
 ref_2.student_id4)
          on ((ref_2.student_id4 MOD
-- 1273707662
 ref_2.ttt) 
              and ((1<>1)))
      where VALUES
-- 191860517
(
          ref_1.ttt) >=
-- 1256437032
 ref_3.ttt) as subq_0
where case when (select xxxxxxxx from students3)
         |
-- 808697565
 IFNULL
-- 1080070491
(
        (select xxxxxxxx from students3)
          ,
        case when EXISTS (
            select  
                ref_4.student_id as c0, 
                (select student_id from students)
                   as c1, 
                subq_0.c0 as c2
              from 
                students as ref_4
              where subq_0.c0 MOD
-- 990608995
 ref_4.student_id) then 54 else 54 end
          ) then 74 else 74 end
     =
-- 865640296
 BINARY
-- 1428491755
(
    FROM_UNIXTIME
-- 2135026650
(
      (select xxxxxxxx from students3)
        ,
      (select xxxxxxxx from students3)
        ))