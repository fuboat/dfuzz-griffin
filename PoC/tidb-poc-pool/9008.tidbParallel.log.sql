select  
  subq_0.c1 as c0, 
  54 as c1, 
  subq_0.c4 as c2, 
  ATAN2
-- 396377017
(
    case when (subq_0.c0 OR
-- 37487770
 subq_0.c2) 
        or ((subq_0.c3 <=
-- 552473416
 subq_0.c2) 
          or (93 LIKE
-- 561717988
 subq_0.c1)) then subq_0.c2 else subq_0.c2 end
      ,
    subq_0.c2) as c3, 
  subq_0.c3 as c4, 
  subq_0.c2 as c5, 
  subq_0.c2 as c6, 
  7 as c7
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_0.ttt as c2, 
        ref_1.student_id3 as c3, 
        ref_2.xxxxxxxx as c4
      from 
        students3 as ref_0
          right join students as ref_1
            inner join students3 as ref_2
            on ((1<>1))
          on (ref_0.ttt >=
-- 114723506
 ref_0.ttt)
      where (ref_2.ttt is not NULL) 
        and ((select ttt from students3)
             LIKE
-- 1812282134
 ref_2.ttt)) as subq_0
where coalesce(VALUES
-- 1778818446
(
      subq_0.c0),
    (select xxxxxxxx from students3)
      ) >=
-- 1750003033
 subq_0.c1