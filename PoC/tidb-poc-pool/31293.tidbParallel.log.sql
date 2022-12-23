select  
  subq_0.c2 as c0, 
  power
-- 1493289156
(
    null,
    case when (subq_0.c0 is NULL) 
        and ((select ttt from students3)
             <=
-- 240263333
 null) then null else null end
      ) as c1, 
  subq_0.c3 as c2, 
  subq_0.c2 as c3, 
  35 as c4, 
  (select student_id3 from students)
     as c5, 
  case when coalesce(SHA
-- 928398892
(
          null),
        null) <
-- 402263674
 case when (1<>1) then case when (null &
-- 1738982993
 subq_0.c1) 
            or (null AND
-- 156046341
 (select xxxxxxxx from students3)
                ) then null else null end
           else case when (null &
-- 1738982993
 subq_0.c1) 
            or (null AND
-- 156046341
 (select xxxxxxxx from students3)
                ) then null else null end
           end
         then subq_0.c1 else subq_0.c1 end
     as c6, 
  subq_0.c1 as c7
from 
  (select  
        case when null <>
-- 17170620
 (select ttt from students3)
               then ref_1.student_id3 else ref_1.student_id3 end
           as c0, 
        ref_2.student_id2 as c1, 
        ref_0.student_id as c2, 
        75 as c3
      from 
        students as ref_0
          right join students as ref_1
            inner join students as ref_2
            on ((ref_1.student_id3 <=
-- 148218652
 null) 
                or (null ||
-- 1247655423
 ref_1.student_id2))
          on (ref_0.student_id = ref_2.student_id )
      where ref_2.student_id &
-- 807869899
 ref_2.student_id2) as subq_0
where case when coalesce(case when null <=
-- 1411681975
 subq_0.c2 then null else null end
          ,
        null) OR
-- 1956246677
 subq_0.c3 then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     ^
-- 1005555898
 case when subq_0.c3 is NULL then case when case when (select ttt from students3)
               ^
-- 243678075
 null then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           is NULL then VALUES
-- 157100161
(
        subq_0.c1) else VALUES
-- 157100161
(
        subq_0.c1) end
       else case when case when (select ttt from students3)
               ^
-- 243678075
 null then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           is NULL then VALUES
-- 157100161
(
        subq_0.c1) else VALUES
-- 157100161
(
        subq_0.c1) end
       end
    