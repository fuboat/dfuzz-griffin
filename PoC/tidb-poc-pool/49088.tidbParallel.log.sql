select  
  JSON_ARRAY
-- 620529490
(
    (select ttt from students3)
      ) as c0, 
  subq_1.c0 as c1, 
  subq_1.c1 as c2, 
  case when (1<>1) then subq_1.c2 else subq_1.c2 end
     as c3, 
  subq_1.c1 as c4
from 
  (select  
        subq_0.c5 as c0, 
        63 as c1, 
        ref_1.student_id3 as c2
      from 
        (select  
                ref_0.ttt as c0, 
                ref_0.ttt as c1, 
                ref_0.student_id4 as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_0.xxxxxxxx as c4, 
                87 as c5, 
                ref_0.ttt as c6
              from 
                students3 as ref_0
              where ref_0.student_id4 <=
-- 1977648522
 null) as subq_0
          left join students as ref_1
            right join students3 as ref_2
            on (ref_1.student_id = ref_2.student_id4 )
          on (subq_0.c1 = ref_2.ttt )
      where ref_1.student_id2 OR
-- 1106059479
 subq_0.c3) as subq_1
where case when case when ((null ^
-- 2004187516
 null) 
            or ((select xxxxxxxx from students3)
                 &&
-- 524872353
 subq_1.c1)) 
          or (((((select ttt from students3)
                     >
-- 1197352298
 subq_1.c1) 
                or (null !=
-- 1957747793
 subq_1.c0)) 
              and (null XOR
-- 1025533459
 null)) 
            or (((select xxxxxxxx from students3)
                   <
-- 1450573622
 34) 
              or (subq_1.c1 is NULL))) then UUID_TO_BIN
-- 681678003
(
          null,
          case when EXISTS (
              select  
                  ref_3.ttt as c0, 
                  ref_3.ttt as c1, 
                  ref_3.student_id4 as c2
                from 
                  students3 as ref_3
                where ((subq_1.c2 is not NULL) 
                    and ((1<>1))) 
                  and (subq_1.c2 is NULL)) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) else UUID_TO_BIN
-- 681678003
(
          null,
          case when EXISTS (
              select  
                  ref_3.ttt as c0, 
                  ref_3.ttt as c1, 
                  ref_3.student_id4 as c2
                from 
                  students3 as ref_3
                where ((subq_1.c2 is not NULL) 
                    and ((1<>1))) 
                  and (subq_1.c2 is NULL)) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) end
         AND
-- 1395132002
 (select xxxxxxxx from students3)
         then nullif(round
-- 1345211322
(
        case when (select xxxxxxxx from students3)
               <
-- 1529195746
 null then null else null end
          ,
        null),
      (select ttt from students3)
        ) else nullif(round
-- 1345211322
(
        case when (select xxxxxxxx from students3)
               <
-- 1529195746
 null then null else null end
          ,
        null),
      (select ttt from students3)
        ) end
     XOR
-- 2137100237
 case when VALUES
-- 326127303
(
        subq_1.c0) &
-- 2040651434
 coalesce((select xxxxxxxx from students3)
          ,
        (select xxxxxxxx from students3)
          ) then subq_1.c0 else subq_1.c0 end
    