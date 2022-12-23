select  
  subq_0.c1 as c0, 
  case when subq_0.c7 OR
-- 1051858969
 nullif(null,
        CONCAT
-- 99885196
(
          null)) then subq_0.c4 else subq_0.c4 end
     as c1, 
  subq_0.c5 as c2, 
  subq_0.c0 as c3, 
  subq_0.c7 as c4, 
  subq_0.c0 as c5, 
  subq_0.c3 as c6, 
  subq_0.c2 as c7, 
  case when subq_0.c4 is NULL then subq_0.c6 else subq_0.c6 end
     as c8, 
  coalesce(subq_0.c2,
    subq_0.c2) as c9, 
  case when (select xxxxxxxx from students3)
         >=
-- 1415505363
 (select xxxxxxxx from students3)
         then subq_0.c0 else subq_0.c0 end
     as c10, 
  subq_0.c2 as c11, 
  subq_0.c5 as c12, 
  subq_0.c5 as c13
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id as c1, 
        ref_1.student_id2 as c2, 
        ref_1.student_id2 as c3, 
        case when (select ttt from students3)
               %
-- 608413784
 null then ref_0.student_id2 else ref_0.student_id2 end
           as c4, 
        ref_0.student_id2 as c5, 
        ref_1.student_id as c6, 
        ref_0.student_id as c7
      from 
        students as ref_0
          right join students as ref_1
          on (null OR
-- 159473059
 (select xxxxxxxx from students3)
                )
      where (ref_1.student_id3 ^
-- 738393740
 ref_0.student_id) 
        or (ref_1.student_id2 is NULL)) as subq_0
where case when ((subq_0.c4 ||
-- 107734713
 (select ttt from students3)
            ) 
        or ((select xxxxxxxx from students3)
             ^
-- 786039021
 (select xxxxxxxx from students3)
            )) 
      and (nullif(null,
          (select ttt from students3)
            ) ^
-- 1968217462
 case when (select xxxxxxxx from students3)
               <
-- 1450573622
 null then case when (1=1) then null else null end
             else case when (1=1) then null else null end
             end
          ) then VALUES
-- 2070199088
(
      subq_0.c0) else VALUES
-- 2070199088
(
      subq_0.c0) end
     =
-- 1896306640
 case when case when (select xxxxxxxx from students3)
             >
-- 1737518944
 null then null else null end
         ||
-- 1910300925
 null then case when subq_0.c3 is not NULL then null else null end
       else case when subq_0.c3 is not NULL then null else null end
       end
    