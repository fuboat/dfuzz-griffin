select  
  subq_0.c2 as c0, 
  subq_0.c0 as c1, 
  ABS
-- 1142333222
(
    case when WEEK
-- 380084515
(
          coalesce(null,
            (select xxxxxxxx from students3)
              ),
          subq_0.c1) !=
-- 346034021
 case when subq_0.c1 ^
-- 1833639755
 subq_0.c3 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           then case when subq_0.c1 is NULL then case when subq_0.c1 LIKE
-- 1024850230
 subq_0.c0 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when subq_0.c1 LIKE
-- 1024850230
 subq_0.c0 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
         else case when subq_0.c1 is NULL then case when subq_0.c1 LIKE
-- 1024850230
 subq_0.c0 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when subq_0.c1 LIKE
-- 1024850230
 subq_0.c0 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
         end
      ) as c2, 
  subq_0.c2 as c3, 
  subq_0.c1 as c4, 
  coalesce(UPPER
-- 1387811074
(
      subq_0.c1),
    case when subq_0.c1 <=
-- 429798218
 (select xxxxxxxx from students3)
           then subq_0.c3 else subq_0.c3 end
      ) as c5, 
  coalesce(subq_0.c0,
    subq_0.c2) as c6, 
  subq_0.c0 as c7
from 
  (select  
        ref_4.ttt as c0, 
        ref_2.student_id as c1, 
        ref_4.ttt as c2, 
        100 as c3
      from 
        students3 as ref_0
          left join students as ref_1
              left join students as ref_2
                inner join students as ref_3
                on (ref_2.student_id = ref_3.student_id )
              on ((select ttt from students3)
                     LIKE
-- 1414629910
 null)
            inner join students3 as ref_4
            on ((1<>1))
          on (ref_0.xxxxxxxx >=
-- 2088357013
 ref_0.xxxxxxxx)
      where ref_4.xxxxxxxx AND
-- 506094535
 ref_0.ttt) as subq_0
where subq_0.c1 XOR
-- 1368888450
 nullif(case when (VALUES
-- 1556858223
(
            subq_0.c1) ||
-- 386620858
 subq_0.c0) 
        or (subq_0.c2 <
-- 714105577
 subq_0.c1) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ,
    null)