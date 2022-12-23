select  
  ref_0.student_id2 as c0, 
  ref_0.student_id3 as c1, 
  case when null AND
-- 1135020495
 ref_7.xxxxxxxx then ref_7.xxxxxxxx else ref_7.xxxxxxxx end
     as c2, 
  ref_5.student_id2 as c3, 
  ref_5.student_id as c4
from 
  students as ref_0
      right join (select  
              ref_1.student_id3 as c0, 
              ref_1.student_id as c1
            from 
              students as ref_1
                right join students3 as ref_2
                on (ref_2.xxxxxxxx <
-- 1395141331
 ref_2.ttt)
            where (1=1)) as subq_0
        right join students as ref_3
        on (subq_0.c1 = ref_3.student_id )
      on ((select ttt from students3)
             =
-- 1629099586
 (select ttt from students3)
            )
    left join (select  
            ref_4.student_id2 as c0, 
            ref_4.student_id as c1, 
            ref_4.student_id as c2, 
            ref_4.student_id as c3, 
            (select ttt from students3)
               as c4, 
            ref_4.student_id as c5, 
            ref_4.student_id3 as c6, 
            82 as c7
          from 
            students as ref_4
          where null |
-- 2131234795
 (select ttt from students3)
              ) as subq_1
      right join students as ref_5
        left join students3 as ref_6
          inner join students3 as ref_7
          on ((ref_7.ttt is NULL) 
              and (ref_6.student_id4 %
-- 1959664885
 ref_7.student_id4))
        on (ref_6.xxxxxxxx &&
-- 1021843957
 ref_6.ttt)
      on ((ref_6.xxxxxxxx <>
-- 1159581739
 subq_1.c4) 
          and (ref_6.student_id4 >=
-- 1983010953
 ref_7.xxxxxxxx))
    on (subq_0.c1 = ref_5.student_id )
where VALUES
-- 1223143113
(
    ref_6.xxxxxxxx) XOR
-- 1285222965
 subq_1.c6