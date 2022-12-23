select  
  ref_4.student_id as c0, 
  case when subq_1.c5 OR
-- 1533422750
 ref_0.xxxxxxxx then case when (select student_id4 from students3)
           <=
-- 55339813
 ref_0.ttt then subq_0.c0 else subq_0.c0 end
       else case when (select student_id4 from students3)
           <=
-- 55339813
 ref_0.ttt then subq_0.c0 else subq_0.c0 end
       end
     as c1
from 
  students3 as ref_0
        inner join (select  
              ref_1.ttt as c0, 
              ref_1.ttt as c1
            from 
              students3 as ref_1
            where EXISTS (
              select  
                  ref_2.student_id4 as c0, 
                  (select student_id from students)
                     as c1, 
                  ref_1.xxxxxxxx as c2
                from 
                  students3 as ref_2
                where ref_1.student_id4 &
-- 695630512
 ref_1.student_id4)) as subq_0
        on (subq_0.c1 |
-- 1711081283
 ref_0.student_id4)
      left join (select  
            ref_3.xxxxxxxx as c0, 
            ref_3.student_id4 as c1, 
            ref_3.student_id4 as c2, 
            ref_3.xxxxxxxx as c3, 
            31 as c4, 
            50 as c5, 
            ref_3.ttt as c6, 
            ref_3.xxxxxxxx as c7, 
            ref_3.student_id4 as c8, 
            ref_3.ttt as c9, 
            ref_3.student_id4 as c10
          from 
            students3 as ref_3
          where (ref_3.xxxxxxxx is not NULL) 
            and (ref_3.xxxxxxxx MOD
-- 76638047
 ref_3.student_id4)) as subq_1
      on (ref_0.student_id4 XOR
-- 1838059441
 MONTH
-- 1124794191
(
            subq_1.c7))
    left join students as ref_4
    on (case when (ref_0.ttt &&
-- 583752421
 subq_0.c0) 
            or ((1=1)) then subq_1.c7 else subq_1.c7 end
           !=
-- 1016685695
 subq_1.c1)
where VALUES
-- 649364334
(
    subq_1.c4) <>
-- 647336451
 subq_1.c7