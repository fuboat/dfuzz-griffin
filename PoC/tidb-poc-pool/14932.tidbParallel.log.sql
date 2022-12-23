select  
  (select student_id from students)
     as c0, 
  28 as c1, 
  (select student_id3 from students)
     as c2, 
  sin
-- 2086169466
(
    JSON_MERGE
-- 574229532
(
      case when (subq_0.c3 is NULL) 
          or ((select ttt from students3)
               ||
-- 1417241452
 subq_0.c3) then null else null end
        ,
      right
-- 103108141
(
        case when (select xxxxxxxx from students3)
               OR
-- 1471491926
 (select ttt from students3)
               then (select ttt from students3)
             else (select ttt from students3)
             end
          ,
        null))) as c3, 
  subq_0.c8 as c4
from 
  (select  
        ref_0.student_id as c0, 
        ref_0.student_id3 as c1, 
        ref_1.student_id3 as c2, 
        ref_1.student_id3 as c3, 
        ref_1.student_id as c4, 
        ref_1.student_id as c5, 
        55 as c6, 
        ref_0.student_id as c7, 
        ref_1.student_id2 as c8
      from 
        students as ref_0
          right join students as ref_1
          on ((1=1))
      where ref_1.student_id2 XOR
-- 132520821
 null) as subq_0
where (case when (subq_0.c4 AND
-- 967803346
 null) 
        or ((subq_0.c0 is NULL) 
          or (subq_0.c2 is NULL)) then null else null end
       !=
-- 1930325509
 coalesce(coalesce(OCT
-- 1467343626
(
          case when (select ttt from students3)
                 &
-- 1336601282
 (select ttt from students3)
                 then subq_0.c5 else subq_0.c5 end
            ),
        VALUES
-- 1718740855
(
          subq_0.c2)),
      log
-- 1857968223
(
        nullif(coalesce(null,
            null),
          null),
        coalesce(coalesce((select ttt from students3)
              ,
            null),
          (select ttt from students3)
            )))) 
  or ((select ttt from students3)
       <>
-- 462761744
 subq_0.c8)