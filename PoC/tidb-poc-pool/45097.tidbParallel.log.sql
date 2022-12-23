select  
  subq_0.c2 as c0
from 
  (select  
        ref_1.ttt as c0, 
        ref_5.student_id4 as c1, 
        ref_2.student_id3 as c2
      from 
        students3 as ref_0
            inner join students3 as ref_1
                right join students as ref_2
                on (ref_1.student_id4 = ref_2.student_id )
              inner join students3 as ref_3
                inner join students3 as ref_4
                on ((1<>1))
              on (ref_1.ttt is not NULL)
            on (ref_0.ttt = ref_3.ttt )
          left join students3 as ref_5
          on ((ref_2.student_id3 =
-- 130901632
 ref_4.student_id4) 
              and ((1=1)))
      where (ref_0.xxxxxxxx !=
-- 2115393921
 ref_4.xxxxxxxx) 
        or ((ref_5.ttt is not NULL) 
          or (ref_5.ttt |
-- 1148917313
 ref_3.student_id4))) as subq_0
where subq_0.c1 &
-- 201412843
 VALUES
-- 1677930180
(
    subq_0.c2)