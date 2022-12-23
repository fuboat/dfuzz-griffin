select  
  subq_1.c3 as c0, 
  ref_2.student_id4 as c1, 
  subq_0.c15 as c2
from 
  (select  
              ref_1.student_id2 as c0, 
              ref_1.student_id as c1, 
              ref_0.xxxxxxxx as c2, 
              ref_1.student_id3 as c3, 
              ref_1.student_id2 as c4, 
              ref_1.student_id3 as c5, 
              ref_0.xxxxxxxx as c6, 
              ref_1.student_id3 as c7, 
              ref_0.ttt as c8, 
              ref_0.xxxxxxxx as c9, 
              ref_1.student_id2 as c10, 
              ref_1.student_id as c11, 
              ref_1.student_id3 as c12, 
              (select student_id2 from students)
                 as c13, 
              ref_0.ttt as c14, 
              ref_1.student_id as c15, 
              ref_1.student_id3 as c16, 
              ref_0.xxxxxxxx as c17
            from 
              students3 as ref_0
                left join students as ref_1
                on (ref_0.student_id4 %
-- 1734575198
 ref_0.ttt)
            where (1=1)) as subq_0
        inner join students3 as ref_2
          left join students as ref_3
          on (ref_2.student_id4 = ref_3.student_id )
        on (subq_0.c8 <=
-- 1335354340
 subq_0.c14)
      right join (select  
                ref_4.student_id4 as c0, 
                ref_4.xxxxxxxx as c1, 
                ref_4.student_id4 as c2, 
                ref_4.student_id4 as c3
              from 
                students3 as ref_4
              where ref_4.ttt is not NULL) as subq_1
          right join students3 as ref_5
          on (((ref_5.xxxxxxxx <>
-- 349517445
 ref_5.ttt) 
                and (ref_5.xxxxxxxx MOD
-- 1265204346
 subq_1.c1)) 
              and ((1<>1)))
        left join (select  
              ref_7.student_id as c0, 
              ref_6.ttt as c1, 
              ref_6.ttt as c2, 
              ref_7.student_id2 as c3, 
              ref_6.student_id4 as c4, 
              ref_7.student_id2 as c5, 
              ref_7.student_id as c6
            from 
              students3 as ref_6
                left join students as ref_7
                on ((ref_7.student_id2 is not NULL) 
                    and ((select student_id4 from students3)
                         is not NULL))
            where ref_6.xxxxxxxx is NULL) as subq_2
        on ((((select xxxxxxxx from students3)
                   <
-- 1789376348
 subq_2.c3) 
              or ((47 XOR
-- 478034945
 subq_2.c1) 
                or ((1=1)))) 
            and (subq_2.c6 <>
-- 1953443376
 ref_5.xxxxxxxx))
      on ((subq_2.c0 <
-- 1544617505
 subq_0.c15) 
          or (subq_2.c3 OR
-- 1106059479
 subq_1.c1))
    inner join students as ref_8
    on (subq_0.c8 MOD
-- 410409117
 subq_0.c2)
where (subq_0.c14 =
-- 382697713
 ref_8.student_id) 
  or (nullif(VALUES
-- 782630773
(
        ref_5.student_id4),
      (select student_id4 from students3)
        ) <
-- 1544617505
 subq_0.c10)