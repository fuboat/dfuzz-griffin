select  
  subq_0.c2 as c0, 
  case when subq_0.c1 !=
-- 376291125
 nullif((select xxxxxxxx from students3)
          ,
        null) then subq_0.c3 else subq_0.c3 end
     as c1
from 
  (select  
        ref_1.student_id3 as c0, 
        37 as c1, 
        (select ttt from students3)
           as c2, 
        ref_0.ttt as c3
      from 
        students3 as ref_0
          left join students as ref_1
          on ((1<>1))
      where EXISTS (
        select  
            ref_1.student_id as c0, 
            ref_1.student_id2 as c1, 
            ref_2.student_id4 as c2, 
            ref_2.student_id4 as c3, 
            ref_1.student_id as c4, 
            ref_0.student_id4 as c5, 
            ref_2.ttt as c6, 
            ref_0.ttt as c7, 
            ref_1.student_id3 as c8, 
            ref_1.student_id3 as c9, 
            ref_0.xxxxxxxx as c10, 
            ref_2.xxxxxxxx as c11, 
            63 as c12, 
            ref_1.student_id3 as c13
          from 
            students3 as ref_2
          where ref_2.ttt >=
-- 1654017501
 ref_1.student_id2)) as subq_0
where case when (select xxxxxxxx from students3)
         *
-- 1108400044
 subq_0.c2 then VALUES
-- 218233570
(
      subq_0.c0) else VALUES
-- 218233570
(
      subq_0.c0) end
     =
-- 2009589844
 subq_0.c0