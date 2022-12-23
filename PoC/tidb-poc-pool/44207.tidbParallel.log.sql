select  
  subq_1.c0 as c0
from 
  (select  
        case when (null /
-- 2132885249
 null) 
            or (subq_0.c0 <
-- 1870725893
 subq_0.c3) then ref_0.ttt else ref_0.ttt end
           as c0, 
        (select student_id4 from students3)
           as c1, 
        subq_0.c2 as c2, 
        subq_0.c1 as c3
      from 
        students3 as ref_0
          right join (select  
                ref_1.ttt as c0, 
                ref_1.student_id4 as c1, 
                ref_1.xxxxxxxx as c2, 
                ref_1.student_id4 as c3, 
                ref_1.xxxxxxxx as c4
              from 
                students3 as ref_1
              where (ref_1.ttt %
-- 1170388403
 ref_1.ttt) 
                or (ref_1.student_id4 is not NULL)) as subq_0
          on ((select ttt from students3)
                 XOR
-- 1004012459
 subq_0.c1)
      where (subq_0.c2 is not NULL) 
        or (case when ref_0.student_id4 %
-- 1058371774
 ref_0.ttt then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             is not NULL)) as subq_1
where case when subq_1.c0 >
-- 459860081
 subq_1.c3 then subq_1.c2 else subq_1.c2 end
     <
-- 445810436
 VALUES
-- 64143910
(
    subq_1.c3)