select  
  subq_0.c1 as c0, 
  coalesce(subq_0.c1,
    (select ttt from students3)
      ) as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4, 
  case when (subq_0.c1 %
-- 1310057911
 (select xxxxxxxx from students3)
          ) 
      and ((select xxxxxxxx from students3)
           *
-- 754975230
 subq_0.c1) then subq_0.c0 else subq_0.c0 end
     as c5, 
  subq_0.c0 as c6
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_3.ttt as c1
      from 
        students as ref_0
            right join students3 as ref_1
            on (ref_1.student_id4 ^
-- 766531234
 ref_1.xxxxxxxx)
          left join students3 as ref_2
              inner join students3 as ref_3
              on (ref_3.student_id4 is not NULL)
            right join students3 as ref_4
            on (ref_2.ttt &
-- 684714733
 ref_4.student_id4)
          on (ref_3.student_id4 >=
-- 738919447
 ref_4.student_id4)
      where (((90 is not NULL) 
            or (null OR
-- 1772054180
 ref_4.student_id4)) 
          and ((ref_4.xxxxxxxx AND
-- 1688156489
 ref_1.ttt) 
            or (ref_1.ttt %
-- 1310057911
 ref_1.xxxxxxxx))) 
        or (ref_4.ttt !=
-- 1029412418
 ref_2.xxxxxxxx)) as subq_0
where subq_0.c1 %
-- 1310057911
 VALUES
-- 1651701462
(
    subq_0.c1)