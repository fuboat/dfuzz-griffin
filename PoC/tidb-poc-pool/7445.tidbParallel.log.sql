select  
  subq_0.c0 as c0, 
  (select student_id3 from students)
     as c1
from 
  students3 as ref_0
      left join (select  
            ref_1.student_id2 as c0
          from 
            students as ref_1
          where (select xxxxxxxx from students3)
               ^
-- 1905241081
 ref_1.student_id3) as subq_0
      on ((subq_0.c0 OR
-- 1505193512
 ref_0.ttt) 
          and (ref_0.xxxxxxxx >=
-- 739273303
 ref_0.xxxxxxxx))
    inner join (select  
          ref_2.student_id4 as c0, 
          ref_2.xxxxxxxx as c1, 
          ref_2.student_id4 as c2, 
          ref_2.xxxxxxxx as c3, 
          ref_2.ttt as c4, 
          14 as c5, 
          (select ttt from students3)
             as c6, 
          ref_2.ttt as c7, 
          ref_2.xxxxxxxx as c8
        from 
          students3 as ref_2
        where (select student_id2 from students)
             is NULL) as subq_1
    on (subq_1.c8 MOD
-- 1369602726
 subq_1.c5)
where (((subq_1.c1 >=
-- 1775473788
 VALUES
-- 588965557
(
          subq_0.c0)) 
      and (subq_1.c3 &
-- 1956297539
 coalesce(subq_1.c2,
          subq_0.c0))) 
    and (ref_0.ttt ||
-- 765326717
 subq_1.c8)) 
  or (subq_1.c0 &
-- 1264095060
 subq_1.c1)