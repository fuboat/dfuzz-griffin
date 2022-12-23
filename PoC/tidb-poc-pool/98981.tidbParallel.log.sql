select  
  subq_0.c0 as c0
from 
  (select  
          ref_0.student_id as c0, 
          (select student_id2 from students)
             as c1, 
          ref_0.student_id2 as c2
        from 
          students as ref_0
        where null &&
-- 160051528
 null) as subq_0
    left join students3 as ref_1
      inner join (select  
            ref_2.student_id4 as c0, 
            ref_2.ttt as c1, 
            ref_2.student_id4 as c2, 
            ref_2.xxxxxxxx as c3, 
            ref_2.ttt as c4
          from 
            students3 as ref_2
          where (ref_2.student_id4 =
-- 324763920
 ref_2.xxxxxxxx) 
            or (ref_2.student_id4 &
-- 1780695788
 ref_2.ttt)) as subq_1
      on (ref_1.ttt OR
-- 1386418627
 ref_1.xxxxxxxx)
    on ((1=1))
where (subq_1.c4 >=
-- 114723506
 subq_0.c0) 
  or (((VALUES
-- 280707300
(
          ref_1.xxxxxxxx) *
-- 200747796
 ref_1.xxxxxxxx) 
      or (coalesce(ref_1.xxxxxxxx,
          ref_1.xxxxxxxx) /
-- 1939964443
 ref_1.ttt)) 
    or (subq_1.c2 %
-- 149798315
 subq_1.c4))