select  
  subq_0.c3 as c0, 
  case when subq_0.c0 ||
-- 34956713
 subq_0.c4 then subq_0.c3 else subq_0.c3 end
     as c1, 
  35 as c2
from 
  (select  
        case when ref_0.xxxxxxxx XOR
-- 232970514
 ref_1.ttt then ref_0.ttt else ref_0.ttt end
           as c0, 
        62 as c1, 
        ref_1.student_id4 as c2, 
        ref_0.student_id4 as c3, 
        ref_1.ttt as c4, 
        ref_0.student_id4 as c5
      from 
        students3 as ref_0
          right join students3 as ref_1
          on (ref_0.student_id4 = ref_1.student_id4 )
      where (ref_1.student_id4 >=
-- 95737916
 (select student_id from students)
            ) 
        or ((ref_0.student_id4 is NULL) 
          or ((ref_1.ttt =
-- 773273718
 ref_0.ttt) 
            and (ref_1.student_id4 |
-- 404726037
 ref_1.xxxxxxxx)))) as subq_0
where ((subq_0.c4 OR
-- 2082360401
 VALUES
-- 1882417411
(
        subq_0.c3)) 
    and ((IS_IPV4
-- 1838823352
(
          MOD
-- 1247119446
(
            (select xxxxxxxx from students3)
              ,
            subq_0.c0)) MOD
-- 1921633998
 (select xxxxxxxx from students3)
          ) 
      or ((select ttt from students3)
           |
-- 1365468160
 subq_0.c2))) 
  or (((subq_0.c3 AND
-- 1734415930
 subq_0.c3) 
      or ((subq_0.c0 !=
-- 302941604
 subq_0.c0) 
        or (subq_0.c2 ||
-- 266510489
 (select student_id4 from students3)
            ))) 
    and (subq_0.c4 ^
-- 1351049773
 nullif((select xxxxxxxx from students3)
          ,
        (select xxxxxxxx from students3)
          )))