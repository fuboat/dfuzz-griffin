select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  39 as c2, 
  subq_0.c2 as c3, 
  subq_0.c0 as c4, 
  subq_0.c2 as c5, 
  subq_0.c0 as c6, 
  subq_0.c2 as c7
from 
  (select  
        ref_3.ttt as c0, 
        ref_4.student_id2 as c1, 
        ref_3.student_id4 as c2
      from 
        students as ref_0
            inner join students3 as ref_1
            on (ref_1.ttt <=
-- 1590079444
 ref_1.xxxxxxxx)
          inner join students3 as ref_2
                left join students3 as ref_3
                on (ref_2.ttt = ref_3.ttt )
              right join students as ref_4
              on (ref_4.student_id MOD
-- 1748349614
 ref_4.student_id)
            left join students3 as ref_5
            on (ref_3.xxxxxxxx =
-- 1253207672
 (select student_id from students)
                  )
          on (ref_5.ttt ||
-- 765326717
 (select student_id4 from students3)
                )
      where ref_2.xxxxxxxx !=
-- 336465782
 VALUES
-- 420544861
(
          ref_1.xxxxxxxx)) as subq_0
where (1=1)