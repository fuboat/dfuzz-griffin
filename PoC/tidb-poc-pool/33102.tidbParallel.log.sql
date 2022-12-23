select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  (select student_id4 from students3)
     as c7
from 
  (select  
        ref_6.student_id2 as c0
      from 
        students3 as ref_0
              left join students3 as ref_1
                inner join students3 as ref_2
                on (ref_1.student_id4 MOD
-- 1516266761
 ref_2.xxxxxxxx)
              on (ref_2.xxxxxxxx <=
-- 620145550
 ref_1.xxxxxxxx)
            inner join students3 as ref_3
            on (ref_2.student_id4 OR
-- 358532290
 ref_1.ttt)
          inner join students3 as ref_4
              inner join students as ref_5
              on (ref_4.ttt =
-- 625032172
 (select ttt from students3)
                    )
            left join students as ref_6
            on (ref_5.student_id2 %
-- 1973594324
 ref_4.ttt)
          on (ref_3.ttt = ref_4.ttt )
      where case when (((select student_id4 from students3)
                   *
-- 289700723
 ref_3.student_id4) 
              or (ref_4.xxxxxxxx <>
-- 1953443376
 ref_1.ttt)) 
            and (ref_1.xxxxxxxx &
-- 1411549676
 ref_3.ttt) then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
           =
-- 231602422
 ref_0.xxxxxxxx) as subq_0
where greatest
-- 1914711381
(
    subq_0.c0,
    nullif((select xxxxxxxx from students3)
        ,
      (select xxxxxxxx from students3)
        )) /
-- 1987231011
 VALUES
-- 472493080
(
    subq_0.c0)