select  
  subq_1.c0 as c0, 
  subq_1.c0 as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  greatest
-- 1711100255
(
    (select student_id4 from students3)
      ,
    case when (select ttt from students3)
           %
-- 608413784
 subq_1.c0 then (select student_id from students)
         else (select student_id from students)
         end
      ) as c4, 
  subq_1.c0 as c5
from 
  (select  
        ref_1.xxxxxxxx as c0
      from 
        (select  
                ref_0.xxxxxxxx as c0, 
                ref_0.student_id4 as c1
              from 
                students3 as ref_0
              where ref_0.ttt ||
-- 1066077375
 (select student_id4 from students3)
                  ) as subq_0
          inner join students3 as ref_1
              right join students3 as ref_2
                inner join students as ref_3
                on ((1<>1))
              on ((1=1))
            inner join students3 as ref_4
            on (ref_1.xxxxxxxx is NULL)
          on (ref_4.xxxxxxxx >=
-- 484238046
 ref_4.xxxxxxxx)
      where (80 is NULL) 
        or (ref_2.student_id4 %
-- 412776091
 ref_3.student_id3)) as subq_1
where (41 MOD
-- 1061730690
 coalesce(subq_1.c0,
      subq_1.c0)) 
  or (case when (select ttt from students3)
           LIKE
-- 1739000681
 case when (1<>1) then null else null end
           then coalesce((select ttt from students3)
          ,
        (select ttt from students3)
          ) else coalesce((select ttt from students3)
          ,
        (select ttt from students3)
          ) end
       >=
-- 114723506
 VALUES
-- 1118520168
(
      subq_1.c0))