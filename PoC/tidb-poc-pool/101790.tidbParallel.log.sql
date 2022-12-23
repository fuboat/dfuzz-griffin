select  
  subq_1.c0 as c0
from 
  (select  
          ref_1.ttt as c0, 
          ref_1.ttt as c1
        from 
          students as ref_0
            left join students3 as ref_1
            on (ref_0.student_id2 = ref_1.student_id4 )
        where 97 is not NULL) as subq_0
    inner join (select  
          ref_2.student_id3 as c0
        from 
          students as ref_2
        where null <
-- 933110197
 ref_2.student_id2) as subq_1
    on (case when (select xxxxxxxx from students3)
               %
-- 1937477084
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
           is not NULL)
where subq_0.c1 <
-- 680466996
 VALUES
-- 1778818446
(
    subq_1.c0)