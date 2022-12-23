select  
  subq_1.c0 as c0
from 
  (select  
            (select student_id from students)
               as c0
          from 
            students3 as ref_0
          where (ref_0.student_id4 MOD
-- 2002495425
 ref_0.ttt) 
            or ((1=1))) as subq_0
      inner join (select  
            ref_1.xxxxxxxx as c0, 
            (select ttt from students3)
               as c1
          from 
            students3 as ref_1
          where ref_1.xxxxxxxx is not NULL) as subq_1
      on ((1<>1))
    left join students as ref_2
            left join students as ref_3
            on ((1<>1))
          left join students as ref_4
            right join students3 as ref_5
            on ((1<>1))
          on ((ref_5.ttt =
-- 1057467587
 ref_5.ttt) 
              or (ref_5.ttt <
-- 532670688
 ref_5.ttt))
        inner join students as ref_6
        on (ref_5.ttt %
-- 628175011
 41)
      inner join students3 as ref_7
      on (ref_2.student_id *
-- 150122846
 ref_4.student_id3)
    on (ref_2.student_id3 <=
-- 552473416
 ref_2.student_id)
where case when (subq_1.c1 AND
-- 1750003033
 ref_7.ttt) 
      and (((1<>1)) 
        and ((subq_0.c0 is NULL) 
          and ((1=1)))) then VALUES
-- 1612071710
(
      ref_5.xxxxxxxx) else VALUES
-- 1612071710
(
      ref_5.xxxxxxxx) end
     is NULL