select  
  (select student_id2 from students)
     as c0, 
  case when (1=1) then case when (select ttt from students3)
           ||
-- 116852281
 subq_1.c9 then subq_1.c2 else subq_1.c2 end
       else case when (select ttt from students3)
           ||
-- 116852281
 subq_1.c9 then subq_1.c2 else subq_1.c2 end
       end
     as c1, 
  case when (subq_1.c8 *
-- 1884485388
 case when subq_1.c2 >
-- 137138978
 subq_1.c7 then null else null end
          ) 
      or (((select ttt from students3)
             <
-- 1987314818
 subq_1.c2) 
        and (((null ^
-- 539448668
 subq_1.c8) 
            or (subq_1.c8 ||
-- 1689767252
 subq_1.c8)) 
          and (subq_1.c8 !=
-- 33688800
 null))) then subq_1.c9 else subq_1.c9 end
     as c2
from 
  (select  
        subq_0.c2 as c0, 
        case when EXISTS (
            select  
                subq_0.c1 as c0, 
                ref_1.ttt as c1, 
                subq_0.c1 as c2
              from 
                students3 as ref_1
              where (select xxxxxxxx from students3)
                   =
-- 2125719275
 subq_0.c0) then 91 else 91 end
           as c1, 
        subq_0.c3 as c2, 
        subq_0.c2 as c3, 
        subq_0.c3 as c4, 
        subq_0.c1 as c5, 
        4 as c6, 
        subq_0.c0 as c7, 
        JSON_MERGE_PRESERVE
-- 258944501
(
          null,
          (select xxxxxxxx from students3)
            ) as c8, 
        subq_0.c2 as c9, 
        coalesce(subq_0.c2,
          subq_0.c2) as c10
      from 
        (select  
              (select student_id from students)
                 as c0, 
              (select student_id from students)
                 as c1, 
              ref_0.student_id as c2, 
              ref_0.student_id as c3
            from 
              students as ref_0
            where (select ttt from students3)
                 =
-- 1266302684
 (select ttt from students3)
                ) as subq_0
      where (((select ttt from students3)
               %
-- 1950227091
 null) 
          or (null &&
-- 1732853176
 subq_0.c0)) 
        or ((select xxxxxxxx from students3)
             &&
-- 1164050524
 case when (11 OR
-- 977630419
 null) 
              and ((select ttt from students3)
                   OR
-- 1010968269
 subq_0.c1) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            )) as subq_1
where st_intersection
-- 1454863585
(
    null,
    subq_1.c8) &&
-- 264203886
 nullif(subq_1.c8,
    subq_1.c8)