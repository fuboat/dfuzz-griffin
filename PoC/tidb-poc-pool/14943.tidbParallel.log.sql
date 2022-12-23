select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3
from 
  (select  
        ref_4.student_id2 as c0
      from 
        students as ref_0
            left join students as ref_1
            on (ref_0.student_id2 is NULL)
          inner join students3 as ref_2
            inner join students3 as ref_3
              right join students as ref_4
              on (ref_3.xxxxxxxx /
-- 880210192
 ref_3.xxxxxxxx)
            on (ref_4.student_id is not NULL)
          on ((ref_2.xxxxxxxx ||
-- 942232734
 ref_4.student_id2) 
              and (ref_2.xxxxxxxx AND
-- 1738912494
 ref_2.xxxxxxxx))
      where (ref_2.ttt >
-- 393352512
 ref_2.ttt) 
        or (ref_3.ttt OR
-- 1456764098
 ref_0.student_id)) as subq_0
where ((select ttt from students3)
       |
-- 1660641217
 case when null =
-- 1406067367
 null then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ) 
  or (INSTR
-- 2124895997
(
      TIME_FORMAT
-- 934490504
(
        case when subq_0.c0 /
-- 914576914
 null then case when (select xxxxxxxx from students3)
                 <>
-- 1502023415
 null then null else null end
             else case when (select xxxxxxxx from students3)
                 <>
-- 1502023415
 null then null else null end
             end
          ,
        subq_0.c0),
      case when (subq_0.c0 XOR
-- 444298960
 null) 
          or (((select xxxxxxxx from students3)
                 is NULL) 
            or (((select xxxxxxxx from students3)
                   XOR
-- 41733544
 (select xxxxxxxx from students3)
                  ) 
              or (null *
-- 1991516270
 null))) then (select ttt from students3)
           else (select ttt from students3)
           end
        ) <>
-- 2141416429
 coalesce(CONCAT
-- 1294060809
(
        subq_0.c0,
        subq_0.c0),
      VALUES
-- 1976594918
(
        subq_0.c0)))