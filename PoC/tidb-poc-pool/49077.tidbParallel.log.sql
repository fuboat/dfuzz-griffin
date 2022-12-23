select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  subq_1.c0 as c4, 
  subq_1.c0 as c5
from 
  (select  
          ref_1.student_id as c0
        from 
          students as ref_0
            right join students as ref_1
            on ((1=1))
        where ref_0.student_id >=
-- 174542394
 null) as subq_0
    left join (select  
          ref_3.ttt as c0
        from 
          students as ref_2
            left join students3 as ref_3
            on ((select xxxxxxxx from students3)
                   /
-- 880210192
 ref_3.student_id4)
        where ref_3.student_id4 OR
-- 1653754212
 ref_3.xxxxxxxx) as subq_1
    on (subq_1.c0 XOR
-- 225627540
 ascii
-- 1394897588
(
          subq_0.c0))
where (subq_0.c0 >=
-- 224170893
 subq_0.c0) 
  or (VALUES
-- 1439046852
(
      subq_0.c0) <
-- 1425530777
 case when ((1<>1)) 
        or (subq_1.c0 LIKE
-- 1213302451
 null) then subq_1.c0 else subq_1.c0 end
      )