select  
  subq_1.c0 as c0, 
  subq_1.c1 as c1
from 
  (select  
          (select xxxxxxxx from students3)
             as c0, 
          ref_0.ttt as c1, 
          ref_0.ttt as c2, 
          ref_0.xxxxxxxx as c3
        from 
          students3 as ref_0
        where ref_0.ttt MOD
-- 1546711646
 ref_0.ttt) as subq_0
    right join (select  
          ref_1.ttt as c0, 
          case when (1<>1) then 17 else 17 end
             as c1
        from 
          students3 as ref_1
        where ref_1.xxxxxxxx /
-- 1546136024
 ref_1.student_id4) as subq_1
    on (subq_0.c1 = subq_1.c0 )
where (subq_0.c3 ||
-- 1992960645
 VALUES
-- 1002100976
(
      subq_0.c2)) 
  or (EXISTS (
    select  
        ref_2.ttt as c0, 
        subq_0.c3 as c1
      from 
        students3 as ref_2
          inner join students as ref_3
          on (ref_2.student_id4 = ref_3.student_id )
      where ref_2.student_id4 is not NULL))