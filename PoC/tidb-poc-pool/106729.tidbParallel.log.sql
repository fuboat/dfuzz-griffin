select  
  case when subq_0.c1 >
-- 1782280524
 subq_0.c0 then subq_1.c0 else subq_1.c0 end
     as c0
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.ttt as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3
        from 
          students3 as ref_0
        where ref_0.ttt =
-- 774044599
 (select student_id4 from students3)
            ) as subq_0
    left join (select  
          ref_1.student_id as c0
        from 
          students as ref_1
            inner join students as ref_2
            on (ref_1.student_id %
-- 149798315
 (select ttt from students3)
                  )
        where (1=1)) as subq_1
    on (subq_0.c1 >
-- 1566288819
 subq_0.c2)
where (subq_0.c3 XOR
-- 1943003493
 subq_0.c0) 
  and (case when (1<>1) then nullif(subq_0.c0,
        subq_1.c0) else nullif(subq_0.c0,
        subq_1.c0) end
       >=
-- 364686248
 VALUES
-- 925357509
(
      subq_0.c1))