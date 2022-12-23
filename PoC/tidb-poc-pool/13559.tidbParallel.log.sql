select  
  subq_0.c0 as c0, 
  (select student_id4 from students3)
     as c1, 
  ref_2.student_id4 as c2, 
  subq_0.c0 as c3, 
  case when (ref_0.student_id /
-- 139671172
 ref_2.ttt) 
      and ((1<>1)) then STR_TO_DATE
-- 356351072
(
      ref_2.ttt,
      subq_0.c1) else STR_TO_DATE
-- 356351072
(
      ref_2.ttt,
      subq_0.c1) end
     as c4, 
  ref_2.ttt as c5
from 
  students as ref_0
      inner join (select  
            ref_1.xxxxxxxx as c0, 
            ref_1.xxxxxxxx as c1
          from 
            students3 as ref_1
          where null ^
-- 791018654
 (select xxxxxxxx from students3)
              ) as subq_0
      on ((ref_0.student_id2 &
-- 397461481
 null) 
          or ((1=1)))
    inner join students3 as ref_2
      right join students3 as ref_3
      on (ref_3.xxxxxxxx XOR
-- 2074374581
 (select ttt from students3)
            )
    on ((case when ref_2.student_id4 ^
-- 214472154
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
             |
-- 1670325922
 ref_0.student_id3) 
        or (subq_0.c0 !=
-- 1310057911
 VALUES
-- 543105141
(
            subq_0.c0)))
where subq_0.c1 *
-- 562824495
 ref_0.student_id2