select  
  subq_0.c0 as c0, 
  subq_0.c6 as c1, 
  subq_0.c3 as c2, 
  coalesce(subq_0.c5,
    subq_0.c2) as c3
from 
  (select  
        ref_1.student_id as c0, 
        ref_0.student_id4 as c1, 
        ref_0.student_id4 as c2, 
        ref_1.student_id2 as c3, 
        ref_1.student_id as c4, 
        ref_1.student_id2 as c5, 
        ref_0.student_id4 as c6
      from 
        students3 as ref_0
          right join students as ref_1
          on (ref_0.ttt >=
-- 2114168275
 ref_0.ttt)
      where ref_0.ttt is NULL) as subq_0
where nullif(case when case when subq_0.c6 %
-- 2036359196
 (select xxxxxxxx from students3)
               then null else null end
           &&
-- 968728872
 subq_0.c6 then null else null end
      ,
    case when VALUES
-- 218233570
(
          subq_0.c3) *
-- 637945550
 subq_0.c4 then length
-- 1157247224
(
        subq_0.c0) else length
-- 1157247224
(
        subq_0.c0) end
      ) <=
-- 225040072
 nullif(coalesce(subq_0.c4,
      subq_0.c0),
    subq_0.c4)