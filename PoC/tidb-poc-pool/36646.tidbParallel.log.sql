select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_0.student_id3 as c0
      from 
        students as ref_0
              right join students3 as ref_1
              on (ref_1.ttt is NULL)
            right join students as ref_2
              right join students as ref_3
                inner join students as ref_4
                on ((1<>1))
              on (ref_2.student_id >=
-- 1023457753
 null)
            on ((1=1))
          left join students3 as ref_5
          on (ref_3.student_id = ref_5.student_id4 )
      where (1=1)) as subq_0
where subq_0.c0 <>
-- 638422090
 VALUES
-- 1517358825
(
    subq_0.c0)