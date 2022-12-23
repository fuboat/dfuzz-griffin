select  
  ref_0.student_id as c0, 
  ref_0.student_id3 as c1, 
  ref_0.student_id2 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  ref_0.student_id2 as c5, 
  ref_0.student_id2 as c6, 
  subq_0.c0 as c7
from 
  students as ref_0
    right join (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id3 as c1
        from 
          students as ref_1
        where ref_1.student_id3 >
-- 82423444
 null) as subq_0
    on (ref_0.student_id2 =
-- 1340051498
 (select ttt from students3)
          )
where ref_0.student_id %
-- 1625828236
 case when nullif((select ttt from students3)
          ,
        ATAN
-- 181401064
(
          null,
          (select xxxxxxxx from students3)
            )) <=
-- 1456549611
 subq_0.c1 then case when (select ttt from students3)
           <>
-- 2026816104
 VALUES
-- 529950122
(
          subq_0.c0) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       else case when (select ttt from students3)
           <>
-- 2026816104
 VALUES
-- 529950122
(
          subq_0.c0) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       end
    