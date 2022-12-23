select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c5 as c3, 
  7 as c4, 
  subq_0.c2 as c5
from 
  (select  
        (select ttt from students3)
           as c0, 
        ref_0.student_id4 as c1, 
        (select ttt from students3)
           as c2, 
        ref_0.ttt as c3, 
        (select student_id3 from students)
           as c4, 
        ref_0.student_id4 as c5
      from 
        students3 as ref_0
      where (ref_0.student_id4 XOR
-- 2051399676
 ref_0.ttt) 
        or (ref_0.student_id4 LIKE
-- 807439594
 ref_0.student_id4)) as subq_0
where (subq_0.c0 OR
-- 750586886
 subq_0.c4) 
  and (EXISTS (
    select  
        case when subq_0.c5 is NULL then case when (1=1) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
             else case when (1=1) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
             end
           as c0, 
        ref_2.student_id2 as c1, 
        case when ((select xxxxxxxx from students3)
                 *
-- 120112429
 null) 
            or (51 is NULL) then ref_2.student_id else ref_2.student_id end
           as c2, 
        AES_ENCRYPT
-- 2001762595
(
          ref_1.xxxxxxxx,
          subq_0.c1) as c3, 
        (select student_id from students)
           as c4
      from 
        students3 as ref_1
          right join students as ref_2
          on (subq_0.c5 is not NULL)
      where ref_1.ttt <>
-- 2111253217
 VALUES
-- 36919663
(
          ref_2.student_id)))