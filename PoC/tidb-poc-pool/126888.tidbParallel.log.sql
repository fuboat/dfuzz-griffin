select  
  ref_0.student_id3 as c0, 
  ref_0.student_id3 as c1, 
  case when (ref_0.student_id2 is NULL) 
      or (ref_0.student_id2 is NULL) then ref_0.student_id3 else ref_0.student_id3 end
     as c2, 
  subq_0.c0 as c3, 
  ref_0.student_id2 as c4, 
  nullif((select ttt from students3)
      ,
    (select ttt from students3)
      ) as c5, 
  subq_0.c0 as c6
from 
  students as ref_0
    right join (select  
          ref_1.student_id2 as c0
        from 
          students as ref_1
        where (1<>1)) as subq_0
    on (subq_0.c0 is not NULL)
where case when (((select xxxxxxxx from students3)
             *
-- 472112824
 ref_0.student_id3) 
        and (EXISTS (
          select  
              subq_0.c0 as c0, 
              ref_0.student_id2 as c1
            from 
              students3 as ref_2
            where (1=1)))) 
      and (null LIKE
-- 1178328378
 case when (select ttt from students3)
               <=
-- 1659131038
 (select xxxxxxxx from students3)
               then atan
-- 1621947727
(
            null,
            ref_0.student_id2) else atan
-- 1621947727
(
            null,
            ref_0.student_id2) end
          ) then (select student_id4 from students3)
       else (select student_id4 from students3)
       end
     >
-- 1883563305
 atan2
-- 129840618
(
    case when (1<>1) then VALUES
-- 377488779
(
        ref_0.student_id) else VALUES
-- 377488779
(
        ref_0.student_id) end
      ,
    coalesce(coalesce((select ttt from students3)
          ,
        null),
      DATE_FORMAT
-- 2026630665
(
        null,
        DAY
-- 1211858853
(
          (select xxxxxxxx from students3)
            ))))