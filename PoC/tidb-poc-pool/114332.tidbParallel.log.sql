select  
  coalesce(subq_0.c1,
    subq_0.c1) as c0, 
  subq_0.c0 as c1, 
  case when (((null MOD
-- 1941690360
 (select ttt from students3)
              ) 
          or (null AND
-- 1448703729
 null)) 
        or ((1=1))) 
      or (subq_0.c2 is not NULL) then subq_1.c0 else subq_1.c0 end
     as c2, 
  subq_1.c0 as c3, 
  subq_1.c0 as c4
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id3 as c3
        from 
          students as ref_0
        where (ref_0.student_id3 is NULL) 
          and (ref_0.student_id3 AND
-- 828388027
 ref_0.student_id)) as subq_0
    right join (select  
          ref_1.student_id2 as c0
        from 
          students as ref_1
        where ref_1.student_id3 is NULL) as subq_1
    on (subq_0.c2 = subq_1.c0 )
where case when ((1=1)) 
      or ((((select xxxxxxxx from students3)
               <>
-- 1469262009
 subq_0.c2) 
          and ((select xxxxxxxx from students3)
               &&
-- 1255179497
 null)) 
        or ((1<>1))) then nullif(case when INET6_NTOA
-- 1090438014
(
            subq_0.c1) /
-- 1626276121
 (select xxxxxxxx from students3)
             then null else null end
        ,
      IFNULL
-- 1166437685
(
        VALUES
-- 925357509
(
          subq_0.c2),
        ORD
-- 1148576388
(
          case when (subq_0.c3 MOD
-- 1748349614
 subq_0.c2) 
              and (subq_0.c3 is not NULL) then subq_0.c0 else subq_0.c0 end
            ))) else nullif(case when INET6_NTOA
-- 1090438014
(
            subq_0.c1) /
-- 1626276121
 (select xxxxxxxx from students3)
             then null else null end
        ,
      IFNULL
-- 1166437685
(
        VALUES
-- 925357509
(
          subq_0.c2),
        ORD
-- 1148576388
(
          case when (subq_0.c3 MOD
-- 1748349614
 subq_0.c2) 
              and (subq_0.c3 is not NULL) then subq_0.c0 else subq_0.c0 end
            ))) end
     OR
-- 1156541312
 subq_0.c2