select  
  SUBDATE
-- 27313951
(
    case when ((subq_0.c0 is not NULL) 
          and (subq_0.c2 is not NULL)) 
        and (((1=1)) 
          and (subq_0.c1 =
-- 1470373109
 (select ttt from students3)
              )) then subq_0.c1 else subq_0.c1 end
      ,
    null) as c0
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_0.ttt as c1, 
        ref_3.student_id2 as c2
      from 
        students3 as ref_0
          inner join students3 as ref_1
              inner join students3 as ref_2
              on ((1<>1))
            left join students as ref_3
            on (ref_2.xxxxxxxx !=
-- 1009957927
 ref_1.student_id4)
          on ((1=1))
      where ref_2.ttt LIKE
-- 1466164434
 (select student_id4 from students3)
          ) as subq_0
where subq_0.c1 ^
-- 735438054
 VALUES
-- 650961105
(
    subq_0.c0)