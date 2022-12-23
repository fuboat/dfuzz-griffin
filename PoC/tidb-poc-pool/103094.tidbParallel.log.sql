select  
  subq_0.c1 as c0, 
  subq_0.c4 as c1, 
  subq_0.c5 as c2, 
  coalesce(case when ((subq_0.c4 =
-- 1469703419
 subq_0.c2) 
          and (((select student_id from students)
                 <>
-- 1286236129
 subq_0.c4) 
            or (subq_0.c2 is NULL))) 
        or ((subq_0.c2 OR
-- 1081038894
 subq_0.c0) 
          and (subq_0.c0 =
-- 2020909913
 subq_0.c2)) then 93 else 93 end
      ,
    subq_0.c0) as c3, 
  subq_0.c1 as c4
from 
  (select  
        ref_3.student_id4 as c0, 
        (select ttt from students3)
           as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_3.ttt as c3, 
        VALUES
-- 2084261667
(
          ref_4.xxxxxxxx) as c4, 
        ref_0.ttt as c5
      from 
        students3 as ref_0
            inner join students3 as ref_1
            on ((1<>1))
          inner join students3 as ref_2
              inner join students3 as ref_3
              on (ref_3.xxxxxxxx >=
-- 318324966
 ref_2.xxxxxxxx)
            left join students3 as ref_4
            on ((1=1))
          on (ref_0.xxxxxxxx is not NULL)
      where ref_2.xxxxxxxx *
-- 816664702
 ref_0.student_id4) as subq_0
where (subq_0.c4 >=
-- 318324966
 subq_0.c2) 
  and ((subq_0.c3 <>
-- 1651945308
 subq_0.c2) 
    and (subq_0.c0 <=
-- 1485039129
 subq_0.c2))