select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2, 
  subq_0.c0 as c3
from 
  (select distinct 
        ref_1.student_id as c0, 
        ref_0.xxxxxxxx as c1
      from 
        students3 as ref_0
          right join students as ref_1
          on (ref_1.student_id2 !=
-- 1365180540
 ref_1.student_id2)
      where ref_1.student_id =
-- 324763920
 ref_1.student_id) as subq_0
where case when coalesce((select ttt from students3)
          ,
        COT
-- 1364180570
(
          case when ((select student_id from students)
                   %
-- 149798315
 null) 
              and (subq_0.c1 is NULL) then subq_0.c0 else subq_0.c0 end
            )) >
-- 1197352298
 VALUES
-- 1942739003
(
        subq_0.c1) then reverse
-- 983459672
(
      null) else reverse
-- 983459672
(
      null) end
     LIKE
-- 1328104339
 nullif((select ttt from students3)
      ,
    COLLATION
-- 1286966948
(
      case when ((select ttt from students3)
               <
-- 480298490
 subq_0.c0) 
          or (subq_0.c0 is not NULL) then case when (select ttt from students3)
               >=
-- 982936784
 null then LEFT
-- 849876229
(
            null,
            subq_0.c0) else LEFT
-- 849876229
(
            null,
            subq_0.c0) end
           else case when (select ttt from students3)
               >=
-- 982936784
 null then LEFT
-- 849876229
(
            null,
            subq_0.c0) else LEFT
-- 849876229
(
            null,
            subq_0.c0) end
           end
        ))