select  
  ref_2.xxxxxxxx as c0, 
  ref_3.student_id4 as c1, 
  ref_2.xxxxxxxx as c2
from 
  students as ref_0
    inner join students as ref_1
          right join students3 as ref_2
              right join students3 as ref_3
              on (ref_2.xxxxxxxx = ref_3.xxxxxxxx )
            inner join students3 as ref_4
                right join students as ref_5
                on (ref_4.student_id4 = ref_5.student_id )
              left join students as ref_6
              on (ref_6.student_id3 =
-- 2110122439
 ref_5.student_id)
            on (ref_3.ttt &
-- 140921664
 ref_6.student_id2)
          on (ref_2.ttt /
-- 1780391104
 ref_4.ttt)
        right join students as ref_7
        on (ref_4.xxxxxxxx LIKE
-- 985119375
 ref_3.ttt)
      left join students as ref_8
      on (ref_6.student_id2 = ref_8.student_id )
    on ((select student_id4 from students3)
           ^
-- 133164871
 ref_6.student_id3)
where (VALUES
-- 1275803427
(
      ref_2.xxxxxxxx) &
-- 1939309556
 ref_3.ttt) 
  or (((((select student_id4 from students3)
             >
-- 1228015056
 (select student_id4 from students3)
            ) 
        or (ref_8.student_id3 OR
-- 38267737
 ref_2.xxxxxxxx)) 
      or (ref_2.xxxxxxxx >
-- 82423444
 ref_8.student_id)) 
    or (ref_4.ttt /
-- 155438144
 ref_2.xxxxxxxx))