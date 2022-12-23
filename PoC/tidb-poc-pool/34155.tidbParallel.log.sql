select  
  subq_0.c0 as c0, 
  10 as c1, 
  subq_0.c1 as c2, 
  subq_0.c3 as c3
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_1.student_id3 as c1, 
        STRCMP
-- 2023334271
(
          ref_1.student_id,
          ref_2.xxxxxxxx) as c2, 
        ref_2.ttt as c3
      from 
        students as ref_0
          right join students as ref_1
            right join students3 as ref_2
            on (ref_2.xxxxxxxx ||
-- 1615935710
 ref_2.xxxxxxxx)
          on (ref_0.student_id = ref_1.student_id )
      where EXISTS (
        select  
            ref_2.xxxxxxxx as c0, 
            ref_3.ttt as c1, 
            ref_3.xxxxxxxx as c2
          from 
            students3 as ref_3
          where ref_2.ttt <>
-- 711845894
 ref_2.ttt)) as subq_0
where (subq_0.c1 is not NULL) 
  or (VALUES
-- 1675439379
(
      subq_0.c3) ^
-- 1905241081
 case when EXISTS (
        select  
            subq_0.c2 as c0
          from 
            students3 as ref_4
          where (1<>1)) then case when subq_0.c0 OR
-- 241909610
 null then nullif(case when (select student_id from students)
                 MOD
-- 2016764524
 (select xxxxxxxx from students3)
                 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ,
          null) else nullif(case when (select student_id from students)
                 MOD
-- 2016764524
 (select xxxxxxxx from students3)
                 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ,
          null) end
         else case when subq_0.c0 OR
-- 241909610
 null then nullif(case when (select student_id from students)
                 MOD
-- 2016764524
 (select xxxxxxxx from students3)
                 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ,
          null) else nullif(case when (select student_id from students)
                 MOD
-- 2016764524
 (select xxxxxxxx from students3)
                 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ,
          null) end
         end
      )