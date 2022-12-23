select  
  ref_1.student_id4 as c0
from 
  students3 as ref_0
    right join students3 as ref_1
        inner join students as ref_2
          right join students3 as ref_3
          on ((((1=1)) 
                or ((select xxxxxxxx from students3)
                     >
-- 201690613
 ref_3.student_id4)) 
              and (null ^
-- 410228794
 (select ttt from students3)
                  ))
        on (ref_2.student_id2 is NULL)
      left join students as ref_4
        inner join students3 as ref_5
        on (ref_5.ttt <
-- 480298490
 ref_4.student_id2)
      on ((EXISTS (
            select  
                ref_2.student_id2 as c0, 
                ref_1.student_id4 as c1, 
                ref_6.xxxxxxxx as c2
              from 
                students3 as ref_6
              where (1=1))) 
          or (ref_4.student_id2 LIKE
-- 1503885238
 ref_1.student_id4))
    on (ref_4.student_id is NULL)
where case when ((ref_1.student_id4 &&
-- 2114738097
 (select student_id4 from students3)
            ) 
        and (ref_3.student_id4 LIKE
-- 655495367
 VALUES
-- 2086888837
(
            ref_5.xxxxxxxx))) 
      and (ref_1.ttt *
-- 378409503
 ref_1.ttt) then ref_4.student_id2 else ref_4.student_id2 end
     !=
-- 35005211
 null