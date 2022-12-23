select  
  subq_0.c2 as c0
from 
  (select  
        case when (1=1) then ref_6.student_id else ref_6.student_id end
           as c0, 
        ref_2.ttt as c1, 
        ref_6.student_id3 as c2
      from 
        students as ref_0
              inner join students3 as ref_1
              on (ref_1.ttt !=
-- 2132262458
 ref_1.ttt)
            inner join students3 as ref_2
            on (ref_0.student_id3 is not NULL)
          left join students as ref_3
            right join students as ref_4
              left join students3 as ref_5
                  left join students as ref_6
                  on (ref_5.ttt &
-- 384810947
 ref_6.student_id2)
                right join students3 as ref_7
                on (ref_7.xxxxxxxx XOR
-- 90403228
 null)
              on (ref_4.student_id3 = ref_7.student_id4 )
            on (ref_7.ttt is not NULL)
          on (ref_1.student_id4 = ref_4.student_id )
      where ref_5.ttt /
-- 2091115381
 ref_3.student_id) as subq_0
where subq_0.c1 &
-- 1199709539
 NULLIF
-- 1512634855
(
    VALUES
-- 110826703
(
      subq_0.c1),
    (select xxxxxxxx from students3)
      )