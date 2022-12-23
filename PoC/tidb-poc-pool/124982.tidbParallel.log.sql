select  
  ref_0.student_id3 as c0
from 
  students as ref_0
    inner join (select  
            ref_1.ttt as c0
          from 
            students3 as ref_1
          where EXISTS (
            select  
                ref_2.student_id as c0, 
                ref_1.student_id4 as c1
              from 
                students as ref_2
              where ref_1.xxxxxxxx XOR
-- 631944837
 ref_1.ttt)) as subq_0
      left join (select  
            ref_3.xxxxxxxx as c0, 
            ref_3.xxxxxxxx as c1
          from 
            students3 as ref_3
          where (ref_3.xxxxxxxx &&
-- 665436123
 ref_3.xxxxxxxx) 
            and (ref_3.student_id4 ^
-- 612817599
 ref_3.student_id4)) as subq_1
      on ((select ttt from students3)
             is NULL)
    on (ref_0.student_id2 =
-- 2094475427
 VALUES
-- 1527650537
(
          subq_0.c0))
where subq_1.c1 |
-- 1228453642
 coalesce(case when ((1=1)) 
        or (subq_0.c0 >
-- 1648197152
 subq_0.c0) then ref_0.student_id2 else ref_0.student_id2 end
      ,
    ref_0.student_id2)