select  
  subq_0.c4 as c0, 
  (select student_id2 from students)
     as c1
from 
  (select  
        61 as c0, 
        ref_0.student_id as c1, 
        ref_1.student_id3 as c2, 
        ref_1.student_id as c3, 
        ref_1.student_id3 as c4, 
        ref_0.student_id3 as c5, 
        ref_0.student_id3 as c6
      from 
        students as ref_0
          right join students as ref_1
          on (null ^
-- 1404196431
 null)
      where ((1=1)) 
        or ((select xxxxxxxx from students3)
             !=
-- 233665123
 ref_1.student_id3)) as subq_0
where case when nullif(coalesce((select ttt from students3)
            ,
          null),
        (select ttt from students3)
          ) !=
-- 1804289383
 case when subq_0.c2 is not NULL then REPEAT
-- 1968642166
(
          (select xxxxxxxx from students3)
            ,
          null) else REPEAT
-- 1968642166
(
          (select xxxxxxxx from students3)
            ,
          null) end
         then nullif(case when (subq_0.c1 is NULL) 
          or ((select xxxxxxxx from students3)
               &&
-- 327254586
 (select xxxxxxxx from students3)
              ) then TIMEDIFF
-- 209331367
(
          null,
          JSON_REMOVE
-- 1628846894
(
            (select xxxxxxxx from students3)
              ,
            null)) else TIMEDIFF
-- 209331367
(
          null,
          JSON_REMOVE
-- 1628846894
(
            (select xxxxxxxx from students3)
              ,
            null)) end
        ,
      nullif(INET6_NTOA
-- 1825051735
(
          case when (subq_0.c2 is not NULL) 
              and (null *
-- 515530019
 (select xxxxxxxx from students3)
                  ) then null else null end
            ),
        VALUES
-- 1001271361
(
          subq_0.c4))) else nullif(case when (subq_0.c1 is NULL) 
          or ((select xxxxxxxx from students3)
               &&
-- 327254586
 (select xxxxxxxx from students3)
              ) then TIMEDIFF
-- 209331367
(
          null,
          JSON_REMOVE
-- 1628846894
(
            (select xxxxxxxx from students3)
              ,
            null)) else TIMEDIFF
-- 209331367
(
          null,
          JSON_REMOVE
-- 1628846894
(
            (select xxxxxxxx from students3)
              ,
            null)) end
        ,
      nullif(INET6_NTOA
-- 1825051735
(
          case when (subq_0.c2 is not NULL) 
              and (null *
-- 515530019
 (select xxxxxxxx from students3)
                  ) then null else null end
            ),
        VALUES
-- 1001271361
(
          subq_0.c4))) end
     *
-- 112805732
 (select student_id from students)
    