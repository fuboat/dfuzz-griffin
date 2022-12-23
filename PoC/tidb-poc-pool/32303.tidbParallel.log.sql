select  
  subq_0.c2 as c0, 
  subq_0.c4 as c1, 
  ref_1.student_id3 as c2, 
  ref_1.student_id2 as c3, 
  ref_1.student_id3 as c4, 
  ref_1.student_id2 as c5, 
  subq_0.c6 as c6, 
  subq_0.c2 as c7, 
  ref_1.student_id3 as c8, 
  ref_1.student_id as c9, 
  subq_0.c4 as c10, 
  case when (1=1) then ref_1.student_id2 else ref_1.student_id2 end
     as c11, 
  subq_0.c1 as c12, 
  FORMAT
-- 1998562957
(
    case when (subq_0.c4 is not NULL) 
        or ((select ttt from students3)
             XOR
-- 126107205
 (select xxxxxxxx from students3)
            ) then case when (select ttt from students3)
             XOR
-- 37487770
 null then ATAN
-- 1287726651
(
          null,
          null) else ATAN
-- 1287726651
(
          null,
          null) end
         else case when (select ttt from students3)
             XOR
-- 37487770
 null then ATAN
-- 1287726651
(
          null,
          null) else ATAN
-- 1287726651
(
          null,
          null) end
         end
      ,
    JSON_LENGTH
-- 1171142496
(
      case when (((select ttt from students3)
                 =
-- 260401255
 null) 
            or ((select xxxxxxxx from students3)
                 AND
-- 932026304
 (select ttt from students3)
                )) 
          and (null AND
-- 932026304
 (select ttt from students3)
              ) then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      subq_0.c2)) as c13, 
  subq_0.c3 as c14
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id as c6
        from 
          students as ref_0
        where ((select ttt from students3)
               !=
-- 1957747793
 ref_0.student_id3) 
          and (ref_0.student_id3 MOD
-- 847228023
 null)) as subq_0
    left join students as ref_1
    on ((1<>1))
where (coalesce(case when coalesce(null,
            (select xxxxxxxx from students3)
              ) >
-- 1548348142
 ref_1.student_id2 then VALUES
-- 1612071710
(
          subq_0.c2) else VALUES
-- 1612071710
(
          subq_0.c2) end
        ,
      (select ttt from students3)
        ) *
-- 1713258270
 nullif(3,
      subq_0.c3)) 
  and (nullif(case when ref_1.student_id3 is not NULL then null else null end
        ,
      (select xxxxxxxx from students3)
        ) =
-- 324763920
 (select ttt from students3)
      )