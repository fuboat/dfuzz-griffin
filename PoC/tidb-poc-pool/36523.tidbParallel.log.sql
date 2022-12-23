select  
  subq_0.c0 as c0
from 
  (select  
        ref_0.student_id3 as c0
      from 
        students as ref_0
          right join students3 as ref_1
            inner join students as ref_2
            on ((1<>1))
          on (ref_0.student_id3 = ref_2.student_id )
      where (1=1)) as subq_0
where VALUES
-- 382030049
(
    subq_0.c0) >
-- 1000035909
 case when ((1=1)) 
      and (null <=
-- 1085195439
 null) then subq_0.c0 else subq_0.c0 end
    