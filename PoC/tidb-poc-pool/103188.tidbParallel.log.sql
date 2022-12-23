select  
  ref_0.xxxxxxxx as c0
from 
  students3 as ref_0
    inner join (select  
                ref_1.ttt as c0, 
                ref_1.ttt as c1, 
                ref_1.student_id4 as c2, 
                ref_1.student_id4 as c3, 
                ref_1.ttt as c4, 
                ref_1.ttt as c5
              from 
                students3 as ref_1
              where (ref_1.xxxxxxxx ^
-- 1272796157
 ref_1.student_id4) 
                and (ref_1.ttt is NULL)) as subq_0
          inner join students3 as ref_2
          on (ref_2.xxxxxxxx is NULL)
        inner join students3 as ref_3
          left join students as ref_4
              left join students3 as ref_5
                left join students as ref_6
                on (ref_5.student_id4 = ref_6.student_id )
              on (ref_6.student_id2 <>
-- 2025187190
 ref_4.student_id)
            left join students3 as ref_7
            on (ref_6.student_id = ref_7.student_id4 )
          on (ref_3.ttt ^
-- 553160358
 ref_7.xxxxxxxx)
        on ((subq_0.c1 /
-- 1960709859
 ref_4.student_id2) 
            or (ref_2.xxxxxxxx is NULL))
      inner join students as ref_8
      on (ref_4.student_id3 = ref_8.student_id )
    on (ref_0.ttt = ref_7.ttt )
where ref_3.xxxxxxxx <>
-- 1953443376
 VALUES
-- 782630773
(
    ref_0.xxxxxxxx)