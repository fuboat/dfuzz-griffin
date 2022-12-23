select  
  subq_1.c2 as c0
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_1.student_id4 as c1, 
        ref_1.student_id4 as c2, 
        subq_0.c0 as c3, 
        case when ref_1.student_id4 <=
-- 1238433452
 ref_1.xxxxxxxx then subq_0.c0 else subq_0.c0 end
           as c4, 
        subq_0.c0 as c5
      from 
        students3 as ref_0
            left join students3 as ref_1
            on (ref_0.xxxxxxxx ||
-- 292423943
 ref_1.student_id4)
          left join (select  
                ref_2.ttt as c0
              from 
                students3 as ref_2
              where ref_2.xxxxxxxx is not NULL) as subq_0
          on (((((ref_0.student_id4 *
-- 150122846
 ref_0.ttt) 
                    or ((subq_0.c0 <
-- 480298490
 ref_1.student_id4) 
                      and ((1<>1)))) 
                  and (subq_0.c0 is not NULL)) 
                and (ref_0.ttt |
-- 586235379
 subq_0.c0)) 
              and (subq_0.c0 is not NULL))
      where ref_1.student_id4 *
-- 2147469841
 ref_0.xxxxxxxx) as subq_1
where ((subq_1.c3 *
-- 378409503
 subq_1.c3) 
    and (subq_1.c0 is not NULL)) 
  or (subq_1.c4 MOD
-- 1586903190
 VALUES
-- 540380270
(
      subq_1.c5))