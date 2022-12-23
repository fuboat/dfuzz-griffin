select  
  subq_0.c6 as c0
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_0.student_id as c1, 
        ref_3.student_id3 as c2, 
        ref_2.student_id4 as c3, 
        ref_4.ttt as c4, 
        ref_4.xxxxxxxx as c5, 
        ref_3.student_id2 as c6, 
        ref_1.xxxxxxxx as c7
      from 
        students as ref_0
                inner join students3 as ref_1
                on ((ref_0.student_id2 <=
-- 148218652
 ref_0.student_id3) 
                    or ((1<>1)))
              left join students3 as ref_2
              on (ref_0.student_id3 = ref_2.student_id4 )
            inner join students as ref_3
            on (ref_2.xxxxxxxx LIKE
-- 1682613748
 ref_2.xxxxxxxx)
          right join students3 as ref_4
          on ((((1<>1)) 
                or (ref_4.ttt &
-- 1755644008
 ref_4.xxxxxxxx)) 
              or (ref_4.xxxxxxxx ||
-- 1638401657
 ref_1.ttt))
      where VALUES
-- 191860517
(
          ref_3.student_id2) *
-- 1769130908
 ref_2.ttt) as subq_0
where (select xxxxxxxx from students3)
     ^
-- 209122023
 subq_0.c5