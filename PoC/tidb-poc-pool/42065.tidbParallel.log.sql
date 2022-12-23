select  
  subq_1.c0 as c0, 
  subq_1.c0 as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  subq_1.c0 as c4, 
  subq_1.c0 as c5, 
  subq_1.c0 as c6, 
  coalesce(subq_1.c0,
    subq_1.c0) as c7, 
  coalesce(subq_1.c0,
    (select student_id4 from students3)
      ) as c8, 
  subq_1.c0 as c9, 
  subq_1.c0 as c10, 
  subq_1.c0 as c11, 
  (select ttt from students3)
     as c12
from 
  (select distinct 
        subq_0.c0 as c0
      from 
        students3 as ref_0
          left join (select  
                ref_1.student_id as c0
              from 
                students as ref_1
              where ref_1.student_id is not NULL) as subq_0
          on (((ref_0.xxxxxxxx <>
-- 1494041167
 ref_0.xxxxxxxx) 
                or (ref_0.student_id4 %
-- 650376838
 (select ttt from students3)
                    )) 
              and (ref_0.student_id4 ||
-- 1772020847
 ref_0.xxxxxxxx))
      where ref_0.ttt ^
-- 1894120867
 ref_0.student_id4) as subq_1
where (EXISTS (
    select  
        subq_1.c0 as c0
      from 
        students3 as ref_2
      where ref_2.ttt ^
-- 236300691
 ref_2.ttt)) 
  or (case when subq_1.c0 MOD
-- 2126925575
 VALUES
-- 1569856258
(
          subq_1.c0) then nullif(nullif(null,
          (select ttt from students3)
            ),
        case when (select xxxxxxxx from students3)
               <>
-- 1286236129
 subq_1.c0 then null else null end
          ) else nullif(nullif(null,
          (select ttt from students3)
            ),
        case when (select xxxxxxxx from students3)
               <>
-- 1286236129
 subq_1.c0 then null else null end
          ) end
       AND
-- 1915554257
 null)