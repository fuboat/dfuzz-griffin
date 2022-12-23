select  
  subq_1.c5 as c0, 
  subq_1.c7 as c1, 
  80 as c2, 
  case when subq_1.c5 !=
-- 1261732794
 (select ttt from students3)
         then subq_1.c2 else subq_1.c2 end
     as c3, 
  subq_1.c0 as c4
from 
  (select  
        subq_0.c3 as c0, 
        subq_0.c2 as c1, 
        12 as c2, 
        ref_0.student_id4 as c3, 
        subq_0.c1 as c4, 
        subq_0.c3 as c5, 
        ref_0.xxxxxxxx as c6, 
        ref_0.xxxxxxxx as c7, 
        subq_0.c1 as c8, 
        ref_0.student_id4 as c9
      from 
        students3 as ref_0
          left join (select  
                (select xxxxxxxx from students3)
                   as c0, 
                ref_1.student_id2 as c1, 
                ref_1.student_id2 as c2, 
                ref_1.student_id3 as c3
              from 
                students as ref_1
              where ref_1.student_id2 is not NULL) as subq_0
          on (ref_0.ttt /
-- 333883724
 subq_0.c2)
      where ref_0.student_id4 /
-- 145723190
 (select student_id4 from students3)
          ) as subq_1
where VALUES
-- 132320548
(
    subq_1.c6) /
-- 852144106
 case when subq_1.c7 ||
-- 1734750190
 null then pow
-- 1860871202
(
      subq_1.c7,
      subq_1.c0) else pow
-- 1860871202
(
      subq_1.c7,
      subq_1.c0) end
    