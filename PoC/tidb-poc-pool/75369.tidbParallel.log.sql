select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_0.xxxxxxxx as c1
      from 
        students3 as ref_0
          inner join students3 as ref_1
            left join students as ref_2
            on ((ref_1.student_id4 *
-- 1360357987
 ref_2.student_id2) 
                or (ref_1.xxxxxxxx ||
-- 1080537395
 ref_1.ttt))
          on (ref_1.xxxxxxxx is NULL)
      where ref_1.ttt >=
-- 321245555
 ref_1.student_id4) as subq_0
where (((subq_0.c1 <>
-- 908604521
 VALUES
-- 83928738
(
          subq_0.c1)) 
      or (subq_0.c1 >=
-- 1479250269
 subq_0.c0)) 
    or (subq_0.c0 ^
-- 2077314238
 15)) 
  or (subq_0.c1 <
-- 1920954715
 repeat
-- 552439960
(
      least
-- 369526314
(
        case when null MOD
-- 192669635
 null then null else null end
          ,
        case when subq_0.c1 is not NULL then subq_0.c1 else subq_0.c1 end
          ),
      null))