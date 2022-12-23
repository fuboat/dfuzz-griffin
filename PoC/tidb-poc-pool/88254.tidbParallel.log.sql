select  
  subq_0.c0 as c0, 
  power
-- 49427405
(
    (select student_id4 from students3)
      ,
    (select ttt from students3)
      ) as c1
from 
  (select  
        ref_1.student_id4 as c0
      from 
        students3 as ref_0
            left join students3 as ref_1
              inner join students3 as ref_2
              on (ref_1.student_id4 = ref_2.student_id4 )
            on (ref_0.ttt = ref_1.ttt )
          inner join students3 as ref_3
            inner join students as ref_4
            on (ref_3.student_id4 = ref_4.student_id )
          on (ref_0.ttt = ref_3.ttt )
      where ref_0.ttt is not NULL) as subq_0
where (null |
-- 524133589
 coalesce((select xxxxxxxx from students3)
        ,
      ATAN2
-- 1916250774
(
        case when (subq_0.c0 /
-- 2103318776
 (select xxxxxxxx from students3)
                ) 
            or (null &
-- 1036140795
 subq_0.c0) then case when null =
-- 1896306640
 (select xxxxxxxx from students3)
                 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when null =
-- 1896306640
 (select xxxxxxxx from students3)
                 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
          ,
        case when subq_0.c0 is NULL then VALUES
-- 168420696
(
            subq_0.c0) else VALUES
-- 168420696
(
            subq_0.c0) end
          ))) 
  and (nullif((select xxxxxxxx from students3)
        ,
      (select xxxxxxxx from students3)
        ) =
-- 1414647625
 subq_0.c0)