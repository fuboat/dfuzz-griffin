select  
  71 as c0, 
  case when ref_3.ttt >=
-- 1676902021
 (select student_id from students)
         then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
     as c1
from 
  students3 as ref_0
        inner join students3 as ref_1
        on ((ref_0.student_id4 is NULL) 
            or (null *
-- 1120048829
 ref_1.ttt))
      left join (select  
              ref_2.xxxxxxxx as c0, 
              ref_2.xxxxxxxx as c1, 
              (select ttt from students3)
                 as c2, 
              78 as c3, 
              ref_2.xxxxxxxx as c4
            from 
              students3 as ref_2
            where ref_2.ttt MOD
-- 410409117
 ref_2.student_id4) as subq_0
        left join students3 as ref_3
        on (subq_0.c2 *
-- 1120048829
 ref_3.ttt)
      on (ref_1.xxxxxxxx is not NULL)
    left join students as ref_4
    on ((1=1))
where VALUES
-- 30817357
(
    ref_3.ttt) <=
-- 1494613810
 ref_3.ttt