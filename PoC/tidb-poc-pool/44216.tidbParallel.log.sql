select  
  subq_0.c2 as c0, 
  case when subq_0.c3 *
-- 112805732
 subq_0.c3 then (select student_id3 from students)
       else (select student_id3 from students)
       end
     as c1, 
  subq_0.c4 as c2, 
  subq_0.c3 as c3
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_0.student_id as c2, 
        ref_1.ttt as c3, 
        case when ref_1.xxxxxxxx MOD
-- 1748349614
 ref_1.xxxxxxxx then (select student_id4 from students3)
             else (select student_id4 from students3)
             end
           as c4, 
        coalesce(ref_1.xxxxxxxx,
          null) as c5, 
        ref_1.xxxxxxxx as c6, 
        ref_0.student_id as c7
      from 
        students as ref_0
          left join students3 as ref_1
          on (ref_1.xxxxxxxx !=
-- 336465782
 ref_1.ttt)
      where (select xxxxxxxx from students3)
           |
-- 1543324176
 ref_0.student_id) as subq_0
where subq_0.c5 MOD
-- 1748349614
 VALUES
-- 280707300
(
    subq_0.c2)