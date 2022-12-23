select  
  case when atan
-- 487351186
(
        ROUND
-- 879795257
(
          subq_0.c0,
          null),
        subq_1.c2) /
-- 971899228
 subq_1.c1 then subq_1.c2 else subq_1.c2 end
     as c0, 
  subq_1.c2 as c1, 
  (select student_id3 from students)
     as c2, 
  subq_0.c0 as c3, 
  subq_1.c0 as c4, 
  coalesce(subq_1.c2,
    subq_1.c1) as c5, 
  subq_0.c0 as c6, 
  case when nullif(30,
        subq_1.c2) is NULL then subq_1.c2 else subq_1.c2 end
     as c7
from 
  (select  
          ref_0.student_id2 as c0
        from 
          students as ref_0
        where TRUNCATE
-- 1447315861
(
            (select xxxxxxxx from students3)
              ,
            ref_0.student_id3) &&
-- 1956297539
 null) as subq_0
    left join (select  
          ref_1.student_id as c0, 
          ref_1.student_id2 as c1, 
          ref_1.student_id3 as c2
        from 
          students as ref_1
        where (1=1)) as subq_1
    on (subq_0.c0 = subq_1.c0 )
where (coalesce((select xxxxxxxx from students3)
        ,
      VALUES
-- 1001271361
(
        subq_0.c0)) >
-- 700108581
 subq_1.c1) 
  and (subq_0.c0 |
-- 40610537
 (select ttt from students3)
      )