select  
  67 as c0
from 
  (select  
        ref_5.student_id2 as c0, 
        ref_1.student_id2 as c1, 
        ref_6.ttt as c2
      from 
        students3 as ref_0
                left join students as ref_1
                on (83 MOD
-- 1061730690
 ref_0.xxxxxxxx)
              inner join students as ref_2
              on (ref_0.student_id4 is NULL)
            inner join students as ref_3
              left join students3 as ref_4
                inner join students as ref_5
                on (ref_4.student_id4 = ref_5.student_id )
              on (ref_3.student_id = ref_5.student_id )
            on (ref_2.student_id = ref_4.student_id4 )
          inner join students3 as ref_6
          on (ref_6.xxxxxxxx OR
-- 1369356620
 ref_2.student_id)
      where 50 is not NULL) as subq_0
where (subq_0.c1 !=
-- 35005211
 (select xxxxxxxx from students3)
      ) 
  or (coalesce(null,
      coalesce(case when null MOD
-- 2009726312
 subq_0.c1 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        case when subq_0.c1 is not NULL then VALUES
-- 540380270
(
            subq_0.c2) else VALUES
-- 540380270
(
            subq_0.c2) end
          )) &&
-- 1610120709
 subq_0.c2)