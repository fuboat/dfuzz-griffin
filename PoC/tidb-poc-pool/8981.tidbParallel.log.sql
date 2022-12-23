select  
  subq_0.c2 as c0, 
  case when (1=1) then subq_0.c1 else subq_0.c1 end
     as c1, 
  subq_0.c0 as c2, 
  subq_0.c1 as c3, 
  coalesce(subq_0.c1,
    subq_0.c2) as c4, 
  subq_0.c1 as c5, 
  subq_0.c0 as c6, 
  79 as c7, 
  subq_0.c2 as c8, 
  DATE
-- 696190181
(
    case when COMPRESS
-- 174293852
(
          subq_0.c2) *
-- 385847495
 (select ttt from students3)
           then coalesce(case when (1<>1) then case when (1<>1) then null else null end
             else case when (1<>1) then null else null end
             end
          ,
        null) else coalesce(case when (1<>1) then case when (1<>1) then null else null end
             else case when (1<>1) then null else null end
             end
          ,
        null) end
      ) as c9, 
  subq_0.c0 as c10, 
  subq_0.c1 as c11, 
  (select ttt from students3)
     as c12, 
  subq_0.c2 as c13, 
  subq_0.c1 as c14, 
  subq_0.c0 as c15, 
  subq_0.c0 as c16, 
  subq_0.c2 as c17, 
  subq_0.c2 as c18, 
  subq_0.c0 as c19, 
  case when subq_0.c2 is not NULL then nullif(subq_0.c2,
      subq_0.c1) else nullif(subq_0.c2,
      subq_0.c1) end
     as c20, 
  subq_0.c2 as c21, 
  16 as c22, 
  case when (subq_0.c1 <>
-- 1567617845
 subq_0.c1) 
      and ((select xxxxxxxx from students3)
           %
-- 867493978
 nullif(null,
          (select xxxxxxxx from students3)
            )) then subq_0.c2 else subq_0.c2 end
     as c23
from 
  (select  
        ref_1.student_id2 as c0, 
        9 as c1, 
        ref_0.student_id4 as c2
      from 
        students3 as ref_0
          right join students as ref_1
          on (ref_1.student_id2 is NULL)
      where VALUES
-- 748284519
(
          ref_0.xxxxxxxx) ||
-- 205134850
 ref_0.xxxxxxxx) as subq_0
where subq_0.c0 is NULL