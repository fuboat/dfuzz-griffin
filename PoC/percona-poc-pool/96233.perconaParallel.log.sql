select  
  subq_1.c16 as c0, 
  (select student_id from students)
     as c1
from 
  (select  
        subq_0.c3 as c0, 
        subq_0.c2 as c1, 
        subq_0.c2 as c2, 
        case when (1<>1) then subq_0.c2 else subq_0.c2 end
           as c3, 
        subq_0.c0 as c4, 
        82 as c5, 
        subq_0.c3 as c6, 
        subq_0.c2 as c7, 
        subq_0.c0 as c8, 
        case when null /
-- 1537417535
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
           as c9, 
        subq_0.c3 as c10, 
        subq_0.c2 as c11, 
        subq_0.c2 as c12, 
        subq_0.c3 as c13, 
        SHA2
-- 1875726174
(
          case when EXISTS (
              select  
                  subq_0.c2 as c0, 
                  ref_3.ttt as c1, 
                  ref_3.student_id4 as c2, 
                  ref_3.ttt as c3, 
                  ref_3.student_id4 as c4
                from 
                  students3 as ref_3
                where ref_3.ttt !=
-- 1258752095
 subq_0.c2) then 98 else 98 end
            ,
          (select student_id from students)
            ) as c14, 
        subq_0.c1 as c15, 
        (select student_id4 from students3)
           as c16, 
        nullif(subq_0.c3,
          subq_0.c3) as c17
      from 
        (select  
              ref_0.xxxxxxxx as c0, 
              ref_0.xxxxxxxx as c1, 
              (select xxxxxxxx from students3)
                 as c2, 
              ref_1.xxxxxxxx as c3
            from 
              students3 as ref_0
                right join students3 as ref_1
                on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
            where EXISTS (
              select  
                  ref_1.ttt as c0, 
                  ref_0.ttt as c1, 
                  ref_1.ttt as c2
                from 
                  students as ref_2
                where (1=1))) as subq_0
      where (select student_id from students)
           <>
-- 674988872
 (select ttt from students3)
          ) as subq_1
where case when (subq_1.c5 <>
-- 622924320
 76) 
      and ((select ttt from students3)
           OR
-- 1822878779
 (select ttt from students3)
          ) then ST_GeometryFromText
-- 1711407441
(
      (select ttt from students3)
        ) else ST_GeometryFromText
-- 1711407441
(
      (select ttt from students3)
        ) end
     OR
-- 1822878779
 coalesce(case when subq_1.c12 is NULL then null else null end
      ,
    radians
-- 1791526833
(
      case when EXISTS (
          select  
              subq_1.c10 as c0
            from 
              students3 as ref_4
            where ref_4.ttt MOD
-- 1420174177
 ref_4.ttt) then (select ttt from students3)
           else (select ttt from students3)
           end
        ))