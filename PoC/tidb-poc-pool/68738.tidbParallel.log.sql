select  
  subq_1.c0 as c0, 
  subq_0.c1 as c1, 
  27 as c2, 
  (select student_id3 from students)
     as c3
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            ref_0.student_id4 as c1, 
            ref_0.student_id4 as c2
          from 
            students3 as ref_0
          where (ref_0.ttt *
-- 1409959708
 ref_0.student_id4) 
            and (ref_0.ttt &
-- 1477171087
 ref_0.xxxxxxxx)) as subq_0
      right join students as ref_1
      on ((null !=
-- 1804289383
 null) 
          or (ref_1.student_id3 LIKE
-- 561717988
 subq_0.c0))
    inner join (select  
            ref_2.student_id4 as c0
          from 
            students3 as ref_2
          where ref_2.ttt |
-- 586235379
 (select ttt from students3)
              ) as subq_1
      inner join (select  
            ref_3.student_id4 as c0, 
            ref_3.ttt as c1, 
            ref_3.student_id4 as c2, 
            ref_3.student_id4 as c3
          from 
            students3 as ref_3
          where ref_3.student_id4 /
-- 2103318776
 null) as subq_2
      on ((1=1))
    on (VALUES
-- 2086888837
(
          subq_0.c0) |
-- 151519934
 subq_2.c1)
where subq_0.c0 %
-- 572660336
 subq_2.c3