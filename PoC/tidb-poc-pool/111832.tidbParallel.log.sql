select  
  subq_0.c1 as c0, 
  case when subq_0.c1 is NULL then subq_0.c2 else subq_0.c2 end
     as c1
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_0.student_id4 as c1, 
        left
-- 403498165
(
          ref_0.student_id4,
          ref_0.xxxxxxxx) as c2
      from 
        students3 as ref_0
            left join students3 as ref_1
              inner join students3 as ref_2
              on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
            on (ref_1.ttt is NULL)
          left join students3 as ref_3
          on ((ref_3.xxxxxxxx is not NULL) 
              and (ref_2.student_id4 =
-- 490371616
 ref_3.xxxxxxxx))
      where ref_0.ttt LIKE
-- 961820431
 ref_3.student_id4) as subq_0
where subq_0.c2 =
-- 1820025014
 coalesce(MONTH
-- 1151209592
(
      subq_0.c0),
    nullif(nullif(case when subq_0.c1 <
-- 285884625
 (select ttt from students3)
               then nullif((select xxxxxxxx from students3)
              ,
            null) else nullif((select xxxxxxxx from students3)
              ,
            null) end
          ,
        null),
      VALUES
-- 229285268
(
        subq_0.c2)))