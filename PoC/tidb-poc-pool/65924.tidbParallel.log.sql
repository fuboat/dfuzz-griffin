select  
  subq_2.c0 as c0, 
  LN
-- 1140858988
(
    MONTHNAME
-- 615952861
(
      ROUND
-- 1640272695
(
        nullif(subq_2.c0,
          subq_2.c0)))) as c1, 
  subq_2.c0 as c2, 
  TIMESTAMP
-- 497905611
(
    case when case when (select ttt from students3)
               &
-- 1374344043
 subq_2.c0 then 86 else 86 end
           =
-- 1756915667
 subq_2.c0 then null else null end
      ) as c3, 
  subq_2.c0 as c4
from 
  (select  
        subq_1.c0 as c0
      from 
        (select  
                ref_0.student_id2 as c0, 
                8 as c1, 
                ref_0.student_id2 as c2, 
                ref_1.ttt as c3, 
                ref_1.xxxxxxxx as c4, 
                ref_1.ttt as c5, 
                ref_1.ttt as c6, 
                ref_0.student_id as c7, 
                ref_0.student_id2 as c8, 
                ref_0.student_id3 as c9, 
                ref_0.student_id2 as c10, 
                ref_1.xxxxxxxx as c11, 
                ref_1.student_id4 as c12, 
                ref_1.ttt as c13
              from 
                students as ref_0
                  left join students3 as ref_1
                  on (ref_1.ttt <=
-- 1034949299
 (select ttt from students3)
                        )
              where ref_1.ttt |
-- 1291554098
 ref_1.xxxxxxxx) as subq_0
          right join (select  
                ref_2.xxxxxxxx as c0, 
                ref_2.ttt as c1
              from 
                students3 as ref_2
              where (1<>1)) as subq_1
          on (subq_0.c6 <
-- 1504569917
 subq_0.c11)
      where VALUES
-- 782091583
(
          subq_0.c7) ^
-- 1899058025
 subq_0.c0) as subq_2
where case when case when (((select ttt from students3)
                 LIKE
-- 1473144500
 subq_2.c0) 
            and ((select student_id from students)
                 ||
-- 524133589
 subq_2.c0)) 
          and (subq_2.c0 ||
-- 765326717
 (select student_id4 from students3)
              ) then subq_2.c0 else subq_2.c0 end
         is NULL then coalesce(case when subq_2.c0 is NULL then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      coalesce(null,
        CEIL
-- 1347584264
(
          null))) else coalesce(case when subq_2.c0 is NULL then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      coalesce(null,
        CEIL
-- 1347584264
(
          null))) end
     =
-- 625032172
 coalesce(null,
    case when (1<>1) then (select ttt from students3)
         else (select ttt from students3)
         end
      )