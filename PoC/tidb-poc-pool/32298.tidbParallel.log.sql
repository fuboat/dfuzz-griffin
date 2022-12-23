select  
  MAKEDATE
-- 1034051019
(
    (select ttt from students3)
      ,
    coalesce(FIELD
-- 752750471
(
        case when (1<>1) then (select ttt from students3)
             else (select ttt from students3)
             end
          ,
        subq_0.c3),
      (select ttt from students3)
        )) as c0, 
  case when case when case when (1=1) then null else null end
             LIKE
-- 1321185876
 (select xxxxxxxx from students3)
             then null else null end
         <=
-- 298374069
 71 then ref_1.student_id2 else ref_1.student_id2 end
     as c1, 
  ref_1.student_id as c2, 
  ref_1.student_id3 as c3, 
  (select student_id from students)
     as c4, 
  subq_0.c0 as c5, 
  ref_2.student_id as c6, 
  ref_1.student_id2 as c7, 
  ref_1.student_id2 as c8, 
  ref_1.student_id as c9, 
  ref_1.student_id3 as c10, 
  ref_2.student_id3 as c11, 
  ref_2.student_id as c12
from 
  (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id as c2, 
            ref_0.student_id3 as c3
          from 
            students as ref_0
          where null OR
-- 532041598
 null) as subq_0
      inner join students as ref_1
      on ((1=1))
    right join students as ref_2
    on ((1=1))
where nullif(nullif(case when (select xxxxxxxx from students3)
             XOR
-- 1518390646
 STR_TO_DATE
-- 1197225213
(
            (select xxxxxxxx from students3)
              ,
            ref_2.student_id3) then null else null end
        ,
      power
-- 1027320899
(
        subq_0.c1,
        null)),
    coalesce(case when ref_1.student_id2 is NULL then LEAST
-- 1561425683
(
          3,
          nullif((select ttt from students3)
              ,
            (select ttt from students3)
              )) else LEAST
-- 1561425683
(
          3,
          nullif((select ttt from students3)
              ,
            (select ttt from students3)
              )) end
        ,
      case when ref_1.student_id3 AND
-- 307294213
 subq_0.c3 then OCT
-- 1705336829
(
          ref_2.student_id2) else OCT
-- 1705336829
(
          ref_2.student_id2) end
        )) =
-- 393352512
 coalesce(VALUES
-- 96759867
(
      ref_1.student_id2),
    case when (1=1) then BIN_TO_UUID
-- 135054024
(
        null) else BIN_TO_UUID
-- 135054024
(
        null) end
      )