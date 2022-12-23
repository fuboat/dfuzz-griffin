select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8
from 
  (select  
        VALUES
-- 2082297190
(
          ref_2.xxxxxxxx) as c0
      from 
        students3 as ref_0
          inner join students as ref_1
            right join students3 as ref_2
            on (ref_2.ttt >
-- 519614992
 ref_1.student_id2)
          on ((ref_0.student_id4 MOD
-- 677860580
 ref_0.xxxxxxxx) 
              or ((1<>1)))
      where ref_0.ttt =
-- 242441532
 ref_0.student_id4) as subq_0
where case when CEIL
-- 1152106249
(
        subq_0.c0) &
-- 1542875900
 (select student_id4 from students3)
         then coalesce(coalesce(case when (select xxxxxxxx from students3)
               /
-- 2116674016
 null then case when (1<>1) then null else null end
             else case when (1<>1) then null else null end
             end
          ,
        right
-- 1961209952
(
          case when subq_0.c0 is NULL then null else null end
            ,
          (select ttt from students3)
            )),
      (select xxxxxxxx from students3)
        ) else coalesce(coalesce(case when (select xxxxxxxx from students3)
               /
-- 2116674016
 null then case when (1<>1) then null else null end
             else case when (1<>1) then null else null end
             end
          ,
        right
-- 1961209952
(
          case when subq_0.c0 is NULL then null else null end
            ,
          (select ttt from students3)
            )),
      (select xxxxxxxx from students3)
        ) end
     <=
-- 1993845863
 subq_0.c0