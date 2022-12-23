select  
  subq_1.c13 as c0, 
  STRCMP
-- 733107653
(
    case when null &
-- 721833452
 subq_1.c11 then case when subq_1.c13 %
-- 740733222
 null then case when null ^
-- 935130086
 subq_1.c12 then nullif((select xxxxxxxx from students3)
              ,
            null) else nullif((select xxxxxxxx from students3)
              ,
            null) end
           else case when null ^
-- 935130086
 subq_1.c12 then nullif((select xxxxxxxx from students3)
              ,
            null) else nullif((select xxxxxxxx from students3)
              ,
            null) end
           end
         else case when subq_1.c13 %
-- 740733222
 null then case when null ^
-- 935130086
 subq_1.c12 then nullif((select xxxxxxxx from students3)
              ,
            null) else nullif((select xxxxxxxx from students3)
              ,
            null) end
           else case when null ^
-- 935130086
 subq_1.c12 then nullif((select xxxxxxxx from students3)
              ,
            null) else nullif((select xxxxxxxx from students3)
              ,
            null) end
           end
         end
      ,
    BENCHMARK
-- 819497510
(
      case when null MOD
-- 586576970
 ATAN
-- 586287168
(
            subq_1.c7,
            subq_1.c12) then null else null end
        ,
      (select ttt from students3)
        )) as c1, 
  subq_1.c6 as c2
from 
  (select  
        23 as c0, 
        subq_0.c2 as c1, 
        subq_0.c1 as c2, 
        case when EXISTS (
            select  
                ref_1.xxxxxxxx as c0, 
                subq_0.c0 as c1, 
                ref_1.xxxxxxxx as c2, 
                ref_1.student_id4 as c3
              from 
                students3 as ref_1
              where (((ref_1.ttt is not NULL) 
                    and (ref_1.ttt =
-- 1320814954
 (select xxxxxxxx from students3)
                        )) 
                  and ((subq_0.c0 ^
-- 1145680133
 null) 
                    or ((1<>1)))) 
                and (ref_1.ttt *
-- 924823342
 ref_1.ttt)) then 18 else 18 end
           as c3, 
        subq_0.c1 as c4, 
        subq_0.c2 as c5, 
        subq_0.c1 as c6, 
        40 as c7, 
        subq_0.c1 as c8, 
        subq_0.c0 as c9, 
        subq_0.c2 as c10, 
        subq_0.c2 as c11, 
        subq_0.c2 as c12, 
        subq_0.c1 as c13
      from 
        (select  
              (select student_id3 from students)
                 as c0, 
              ref_0.student_id3 as c1, 
              ref_0.student_id as c2
            from 
              students as ref_0
            where null <>
-- 608593563
 null) as subq_0
      where case when null LIKE
-- 906887777
 (select xxxxxxxx from students3)
               then (select ttt from students3)
             else (select ttt from students3)
             end
           MOD
-- 1984311443
 subq_0.c0) as subq_1
where (subq_1.c11 ^
-- 131846392
 nullif(case when nullif(null,
            null) =
-- 1695628112
 subq_1.c5 then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      (select ttt from students3)
        )) 
  and (subq_1.c0 >=
-- 1221096314
 (select xxxxxxxx from students3)
      )