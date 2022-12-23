select  
  subq_0.c0 as c0, 
  43 as c1, 
  subq_0.c1 as c2, 
  44 as c3, 
  subq_0.c1 as c4, 
  subq_0.c0 as c5, 
  COT
-- 139329709
(
    subq_0.c1) as c6, 
  MINUTE
-- 1296227843
(
    subq_0.c0) as c7, 
  subq_0.c1 as c8, 
  subq_0.c0 as c9, 
  54 as c10, 
  subq_0.c0 as c11, 
  subq_0.c1 as c12
from 
  (select  
        ref_0.student_id2 as c0, 
        (select ttt from students3)
           as c1
      from 
        students as ref_0
              right join students3 as ref_1
              on ((1=1))
            inner join students3 as ref_2
            on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
          left join students as ref_3
          on (((select xxxxxxxx from students3)
                   XOR
-- 1523783727
 ref_3.student_id2) 
              or (ref_1.ttt OR
-- 436877981
 ref_2.xxxxxxxx))
      where ((ref_2.xxxxxxxx &
-- 414930983
 ref_0.student_id2) 
          or (ref_0.student_id2 %
-- 1970996743
 ref_1.ttt)) 
        or (EXISTS (
          select  
              ref_1.ttt as c0, 
              ref_3.student_id as c1
            from 
              students as ref_4
            where ((1<>1)) 
              or (ref_2.xxxxxxxx &&
-- 1744893147
 ref_1.ttt)))) as subq_0
where (subq_0.c0 <
-- 1362407396
 subq_0.c1) 
  or (case when case when null /
-- 1312033081
 (select xxxxxxxx from students3)
               then VALUES
-- 2133971114
(
            subq_0.c0) else VALUES
-- 2133971114
(
            subq_0.c0) end
           <
-- 1498664542
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
       >
-- 144511610
 subq_0.c0)