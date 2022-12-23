select  
  subq_1.c1 as c0
from 
  (select  
        42 as c0, 
        ref_4.ttt as c1
      from 
        (select  
                ref_0.student_id4 as c0
              from 
                students3 as ref_0
              where (select student_id4 from students3)
                   MOD
-- 1707421716
 ref_0.xxxxxxxx) as subq_0
          right join students as ref_1
                inner join students3 as ref_2
                  left join students3 as ref_3
                  on (ref_2.student_id4 = ref_3.student_id4 )
                on (ref_1.student_id2 = ref_2.student_id4 )
              left join students3 as ref_4
              on (ref_3.xxxxxxxx = ref_4.xxxxxxxx )
            left join students as ref_5
            on (ref_4.student_id4 is not NULL)
          on (subq_0.c0 is NULL)
      where ref_2.xxxxxxxx <>
-- 503930359
 ref_5.student_id) as subq_1
where coalesce(case when subq_1.c0 /
-- 115642677
 case when (null =
-- 111371690
 (select xxxxxxxx from students3)
                ) 
            and (subq_1.c1 |
-- 1434827330
 subq_1.c1) then nullif((select xxxxxxxx from students3)
              ,
            (select xxxxxxxx from students3)
              ) else nullif((select xxxxxxxx from students3)
              ,
            (select xxxxxxxx from students3)
              ) end
           then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ,
    coalesce(case when subq_1.c0 |
-- 1255718783
 subq_1.c0 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      VALUES
-- 650012394
(
        subq_1.c1))) =
-- 111371690
 case when (subq_1.c0 &
-- 854659579
 (select xxxxxxxx from students3)
          ) 
      or (subq_1.c0 OR
-- 167938335
 subq_1.c0) then nullif((select xxxxxxxx from students3)
        ,
      case when ((subq_1.c1 is NULL) 
            or (subq_1.c1 &
-- 1524216848
 subq_1.c0)) 
          and ((select xxxxxxxx from students3)
               <>
-- 503930359
 (select student_id from students)
              ) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ) else nullif((select xxxxxxxx from students3)
        ,
      case when ((subq_1.c1 is NULL) 
            or (subq_1.c1 &
-- 1524216848
 subq_1.c0)) 
          and ((select xxxxxxxx from students3)
               <>
-- 503930359
 (select student_id from students)
              ) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ) end
    