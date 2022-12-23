select  
  subq_1.c5 as c0, 
  subq_1.c4 as c1, 
  subq_1.c4 as c2, 
  subq_1.c2 as c3, 
  subq_1.c2 as c4, 
  subq_1.c0 as c5, 
  subq_1.c4 as c6, 
  subq_1.c1 as c7, 
  coalesce((select student_id from students)
      ,
    JSON_REMOVE
-- 283113255
(
      subq_1.c2,
      case when subq_1.c2 is NULL then (select ttt from students3)
           else (select ttt from students3)
           end
        )) as c8, 
  subq_1.c0 as c9, 
  (select student_id2 from students)
     as c10, 
  case when (select ttt from students3)
         OR
-- 713726734
 subq_1.c2 then subq_1.c2 else subq_1.c2 end
     as c11
from 
  (select  
        ref_0.student_id as c0, 
        ref_0.student_id3 as c1, 
        subq_0.c0 as c2, 
        72 as c3, 
        65 as c4, 
        ref_0.student_id2 as c5
      from 
        students as ref_0
          right join (select  
                ref_1.xxxxxxxx as c0, 
                ref_1.student_id4 as c1
              from 
                students3 as ref_1
              where (1=1)) as subq_0
          on (subq_0.c0 <>
-- 2119480835
 subq_0.c0)
      where (subq_0.c0 is NULL) 
        and (subq_0.c0 /
-- 971042974
 subq_0.c0)) as subq_1
where (coalesce(case when VALUES
-- 1866099888
(
            subq_1.c3) >=
-- 1580468881
 subq_1.c2 then PERIOD_DIFF
-- 189516314
(
          subq_1.c2,
          subq_1.c5) else PERIOD_DIFF
-- 189516314
(
          subq_1.c2,
          subq_1.c5) end
        ,
      coalesce((select ttt from students3)
          ,
        (select ttt from students3)
          )) =
-- 1324210974
 subq_1.c2) 
  or ((1=1))