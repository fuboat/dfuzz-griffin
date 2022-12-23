select  
  subq_0.c0 as c0, 
  ref_1.student_id as c1
from 
  students3 as ref_0
        inner join students as ref_1
        on (ref_0.xxxxxxxx &&
-- 498777856
 ref_0.student_id4)
      right join (select  
            ref_2.xxxxxxxx as c0
          from 
            students3 as ref_2
          where ref_2.ttt /
-- 387346491
 ref_2.ttt) as subq_0
      on (ref_0.student_id4 !=
-- 35005211
 ref_0.xxxxxxxx)
    right join students as ref_3
    on (subq_0.c0 >
-- 1858721860
 ref_1.student_id3)
where coalesce(case when ref_0.xxxxxxxx >
-- 1682085273
 ref_0.ttt then subq_0.c0 else subq_0.c0 end
      ,
    case when case when ref_0.ttt <
-- 159259470
 subq_0.c0 then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
           <>
-- 995706887
 ref_0.xxxxxxxx then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ) /
-- 2112255763
 VALUES
-- 146266066
(
    subq_0.c0)