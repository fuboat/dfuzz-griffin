select  
  subq_0.c0 as c0, 
  subq_0.c2 as c1, 
  subq_0.c0 as c2
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_0.student_id3 as c1, 
        ref_2.student_id as c2
      from 
        students as ref_0
            right join students3 as ref_1
            on (ref_0.student_id3 = ref_1.student_id4 )
          right join students as ref_2
            left join students as ref_3
            on (ref_2.student_id is not NULL)
          on ((1=1))
      where (select student_id4 from students3)
           !=
-- 35005211
 ref_1.xxxxxxxx) as subq_0
where case when decode
-- 607165449
(
        subq_0.c2,
        subq_0.c2) LIKE
-- 672655340
 coalesce(case when subq_0.c1 %
-- 137806862
 (select xxxxxxxx from students3)
               then null else null end
          ,
        CONCAT_WS
-- 30387226
(
          null,
          (select ttt from students3)
            )) then ROUND
-- 442366146
(
      subq_0.c1,
      nullif(subq_0.c0,
        subq_0.c1)) else ROUND
-- 442366146
(
      subq_0.c1,
      nullif(subq_0.c0,
        subq_0.c1)) end
     &
-- 1411549676
 case when ((null >
-- 1111783898
 null) 
        or ((select xxxxxxxx from students3)
             *
-- 387346491
 (select xxxxxxxx from students3)
            )) 
      or ((((select ttt from students3)
               <>
-- 2058657199
 null) 
          or (((select ttt from students3)
                 %
-- 608413784
 null) 
            or ((select xxxxxxxx from students3)
                 *
-- 387346491
 (select xxxxxxxx from students3)
                ))) 
        or ((select xxxxxxxx from students3)
             !=
-- 336465782
 (select ttt from students3)
            )) then nullif((select xxxxxxxx from students3)
        ,
      VALUES
-- 420544861
(
        subq_0.c0)) else nullif((select xxxxxxxx from students3)
        ,
      VALUES
-- 420544861
(
        subq_0.c0)) end
    