select  
  (select xxxxxxxx from students3)
     as c0, 
  EXP
-- 1438010475
(
    subq_0.c5) as c1
from 
  (select  
        ref_5.ttt as c0, 
        ref_2.xxxxxxxx as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_2.ttt as c3, 
        ref_2.ttt as c4, 
        ref_2.xxxxxxxx as c5
      from 
        students3 as ref_0
              inner join students3 as ref_1
                left join students3 as ref_2
                on ((select student_id from students)
                       &
-- 553363473
 ref_2.xxxxxxxx)
              on (ref_2.student_id4 !=
-- 317377203
 ref_1.ttt)
            right join students as ref_3
              left join students3 as ref_4
              on (ref_4.student_id4 AND
-- 1525132395
 ref_4.xxxxxxxx)
            on ((ref_1.student_id4 is NULL) 
                and ((ref_0.student_id4 !=
-- 379783181
 ref_1.xxxxxxxx) 
                  and (((1=1)) 
                    and ((1=1)))))
          inner join students3 as ref_5
          on ((1<>1))
      where ref_1.ttt is NULL) as subq_0
where nullif(case when ((41 <=
-- 86291477
 49) 
          or (subq_0.c3 is NULL)) 
        and ((85 >=
-- 706669428
 subq_0.c3) 
          or ((select xxxxxxxx from students3)
               AND
-- 506094535
 (select student_id from students)
              )) then VALUES
-- 457581845
(
        subq_0.c0) else VALUES
-- 457581845
(
        subq_0.c0) end
      ,
    (select student_id4 from students3)
      ) >
-- 1959405922
 subq_0.c5