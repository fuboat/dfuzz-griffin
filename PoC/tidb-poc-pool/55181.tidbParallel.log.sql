select  
  ref_3.xxxxxxxx as c0
from 
  students as ref_0
      inner join students3 as ref_1
        right join students as ref_2
          right join students3 as ref_3
          on ((ref_3.xxxxxxxx is not NULL) 
              and ((1=1)))
        on ((1<>1))
      on (ref_0.student_id3 = ref_3.student_id4 )
    inner join students as ref_4
          right join students3 as ref_5
              right join students3 as ref_6
              on (ref_5.xxxxxxxx %
-- 140921664
 ref_6.xxxxxxxx)
            inner join students3 as ref_7
            on ((1<>1))
          on (ref_5.student_id4 >=
-- 1256437032
 ref_5.xxxxxxxx)
        inner join students3 as ref_8
        on (ref_5.student_id4 &&
-- 237123558
 ref_7.ttt)
      left join students3 as ref_9
        left join students3 as ref_10
        on (ref_9.student_id4 is not NULL)
      on (ref_8.ttt &
-- 1755644008
 ref_7.ttt)
    on (ref_2.student_id2 <>
-- 808681861
 ref_6.ttt)
where ref_10.ttt %
-- 1199709539
 VALUES
-- 1961205062
(
    ref_9.ttt)