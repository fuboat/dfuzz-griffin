select  
  ref_0.student_id2 as c0, 
  case when ref_0.student_id2 is NULL then ref_0.student_id else ref_0.student_id end
     as c1, 
  (select xxxxxxxx from students3)
     as c2
from 
  students as ref_0
    left join (select  
          ref_1.ttt as c0, 
          ref_1.ttt as c1, 
          ref_1.ttt as c2
        from 
          students3 as ref_1
        where ref_1.ttt LIKE
-- 1464793803
 ref_1.ttt) as subq_0
    on (INET6_ATON
-- 582949170
(
          null) &&
-- 2011134716
 ref_0.student_id2)
where ref_0.student_id3 >=
-- 10873705
 case when case when VALUES
-- 104558641
(
            ref_0.student_id2) LIKE
-- 231320970
 subq_0.c1 then coalesce((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) else coalesce((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ) end
         >
-- 1714061190
 ref_0.student_id3 then ref_0.student_id3 else ref_0.student_id3 end
    