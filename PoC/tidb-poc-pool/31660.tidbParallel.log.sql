select  
  case when (subq_0.c6 ||
-- 937558955
 83) 
      and ((case when subq_0.c6 |
-- 786039021
 null then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             >
-- 1548348142
 (select ttt from students3)
            ) 
        or (case when subq_0.c1 XOR
-- 2037770478
 null then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             &&
-- 269455306
 (select xxxxxxxx from students3)
            )) then ref_2.student_id else ref_2.student_id end
     as c0, 
  ref_2.student_id as c1, 
  subq_0.c2 as c2, 
  ref_2.student_id as c3, 
  84 as c4, 
  subq_0.c4 as c5, 
  ref_2.student_id2 as c6, 
  35 as c7, 
  ref_2.student_id3 as c8, 
  subq_0.c4 as c9, 
  subq_0.c3 as c10, 
  ref_2.student_id2 as c11, 
  subq_0.c0 as c12, 
  subq_0.c5 as c13
from 
  (select  
          ref_0.student_id as c0, 
          ref_1.student_id4 as c1, 
          ref_1.student_id4 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_1.ttt as c5, 
          ref_1.ttt as c6
        from 
          students as ref_0
            inner join students3 as ref_1
            on (ref_1.ttt >
-- 446340713
 ref_0.student_id3)
        where 95 %
-- 149798315
 ref_1.ttt) as subq_0
    right join students as ref_2
    on (subq_0.c6 >=
-- 1486222842
 (select xxxxxxxx from students3)
          )
where coalesce(IFNULL
-- 1782648142
(
      VALUES
-- 1675439379
(
        subq_0.c6),
      subq_0.c6),
    CONCAT_WS
-- 1033206202
(
      subq_0.c1,
      (select xxxxxxxx from students3)
        )) LIKE
-- 2416949
 subq_0.c5