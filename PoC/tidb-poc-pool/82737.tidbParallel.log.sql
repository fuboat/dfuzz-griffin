select  
  coalesce(ref_0.xxxxxxxx,
    (select xxxxxxxx from students3)
      ) as c0, 
  (select ttt from students3)
     as c1
from 
  students3 as ref_0
    left join students3 as ref_1
        inner join students3 as ref_2
        on ((ref_2.ttt <
-- 480298490
 ref_1.student_id4) 
            and (ref_1.ttt |
-- 606199759
 ref_2.xxxxxxxx))
      inner join (select  
            ref_3.student_id as c0
          from 
            students as ref_3
              inner join students3 as ref_4
              on (ref_3.student_id =
-- 780821396
 null)
          where (ref_3.student_id >
-- 292218004
 ref_4.ttt) 
            and (ref_4.xxxxxxxx OR
-- 159473059
 ref_4.xxxxxxxx)) as subq_0
      on ((select student_id4 from students3)
             is not NULL)
    on (ref_1.xxxxxxxx !=
-- 2145174067
 ref_2.student_id4)
where coalesce(VALUES
-- 962564682
(
      ref_1.ttt),
    (select ttt from students3)
      ) |
-- 586235379
 ref_2.ttt