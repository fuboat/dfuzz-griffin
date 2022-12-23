select  
  subq_0.c0 as c0, 
  LOG
-- 604969710
(
    subq_0.c0,
    71) as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3, 
  subq_0.c2 as c4, 
  right
-- 1970086681
(
    (select xxxxxxxx from students3)
      ,
    case when subq_0.c0 <=
-- 776532036
 (select xxxxxxxx from students3)
           then case when (select ttt from students3)
             =
-- 296864819
 subq_0.c2 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when (select ttt from students3)
             =
-- 296864819
 subq_0.c2 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
      ) as c5, 
  POWER
-- 1241027172
(
    subq_0.c2,
    subq_0.c2) as c6, 
  HEX
-- 251836754
(
    nullif(JSON_OBJECT
-- 1348325554
(
        coalesce(null,
          null),
        CONCAT_WS
-- 877068972
(
          null,
          subq_0.c1)),
      null)) as c7
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_0.student_id3 as c1, 
        ref_1.student_id3 as c2
      from 
        students as ref_0
            right join students as ref_1
            on (((1<>1)) 
                and ((select xxxxxxxx from students3)
                     <=
-- 407487131
 ref_1.student_id))
          right join students as ref_2
            right join students3 as ref_3
              inner join students3 as ref_4
              on ((ref_3.ttt ^
-- 452456682
 ref_4.xxxxxxxx) 
                  or (ref_3.student_id4 *
-- 338888228
 ref_3.xxxxxxxx))
            on (ref_4.student_id4 |
-- 1344593499
 ref_4.xxxxxxxx)
          on (ref_2.student_id2 /
-- 1605894428
 (select student_id4 from students3)
                )
      where ref_4.xxxxxxxx OR
-- 309198987
 ref_3.ttt) as subq_0
where (subq_0.c1 !=
-- 35005211
 VALUES
-- 1675439379
(
      subq_0.c1)) 
  or (CONCAT_WS
-- 1390865725
(
      null,
      coalesce(null,
        null)) >=
-- 624549797
 case when BIN_TO_UUID
-- 1607774548
(
          null,
          (select student_id4 from students3)
            ) XOR
-- 2039723618
 null then floor
-- 627153538
(
        (select xxxxxxxx from students3)
          ) else floor
-- 627153538
(
        (select xxxxxxxx from students3)
          ) end
      )