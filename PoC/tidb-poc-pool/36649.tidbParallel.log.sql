select  
  subq_0.c4 as c0, 
  case when subq_0.c0 XOR
-- 1537113991
 subq_0.c3 then subq_0.c5 else subq_0.c5 end
     as c1, 
  subq_0.c0 as c2, 
  subq_0.c4 as c3, 
  subq_0.c1 as c4, 
  subq_0.c2 as c5
from 
  (select  
        case when ref_3.student_id is NULL then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
           as c0, 
        ref_3.student_id2 as c1, 
        ref_3.student_id3 as c2, 
        ref_1.student_id4 as c3, 
        case when (1<>1) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
           as c4, 
        (select student_id4 from students3)
           as c5, 
        ref_0.student_id4 as c6
      from 
        students3 as ref_0
            right join students3 as ref_1
              right join students3 as ref_2
              on (ref_2.xxxxxxxx ^
-- 1312496221
 ref_1.ttt)
            on (ref_1.ttt %
-- 223519192
 ref_0.ttt)
          left join students as ref_3
          on (null XOR
-- 202314462
 ref_1.ttt)
      where ref_0.ttt OR
-- 1625679695
 ref_2.student_id4) as subq_0
where ((subq_0.c6 is not NULL) 
    and ((subq_0.c0 /
-- 510935322
 JSON_UNQUOTE
-- 398394161
(
          subq_0.c0)) 
      or (subq_0.c2 >
-- 615643683
 subq_0.c0))) 
  or (((subq_0.c0 ^
-- 263210762
 subq_0.c6) 
      and ((select ttt from students3)
           is not NULL)) 
    or (subq_0.c1 is not NULL))