select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  (select ttt from students3)
     as c3
from 
  (select  
          ref_0.student_id4 as c0
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx =
-- 638055389
 (select student_id4 from students3)
            ) as subq_0
    left join (select  
          ref_2.ttt as c0, 
          ref_1.ttt as c1
        from 
          students3 as ref_1
            left join students3 as ref_2
            on ((ref_2.student_id4 LIKE
-- 840791588
 ref_2.xxxxxxxx) 
                and ((select ttt from students3)
                     <>
-- 256004034
 ref_2.ttt))
        where (ref_1.xxxxxxxx is NULL) 
          or (ref_2.xxxxxxxx >=
-- 1484375282
 ref_2.student_id4)) as subq_1
    on (subq_1.c1 &&
-- 795903036
 (select ttt from students3)
          )
where coalesce(null,
    VALUES
-- 616236492
(
      subq_0.c0)) OR
-- 1787171368
 case when (subq_1.c1 ^
-- 197854369
 subq_0.c0) 
      and (subq_1.c1 is NULL) then subq_0.c0 else subq_0.c0 end
    