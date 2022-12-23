select  
  subq_0.c0 as c0
from 
  (select  
            ref_0.student_id3 as c0
          from 
            students as ref_0
          where (((1=1)) 
              and ((select xxxxxxxx from students3)
                   ^
-- 40610537
 null)) 
            or ((1<>1))) as subq_0
      right join students as ref_1
        left join students3 as ref_2
        on ((ref_2.ttt is not NULL) 
            or (ref_2.ttt XOR
-- 159473059
 33))
      on (ref_1.student_id is NULL)
    left join students3 as ref_3
    on ((EXISTS (
          select  
              ref_4.xxxxxxxx as c0
            from 
              students3 as ref_4
                  right join students3 as ref_5
                  on ((select student_id2 from students)
                         is NULL)
                inner join students3 as ref_6
                on (41 is NULL)
            where ref_5.ttt <=
-- 87755422
 ref_6.ttt)) 
        and (ref_2.ttt >
-- 1414647625
 null))
where VALUES
-- 146266066
(
    ref_2.xxxxxxxx) XOR
-- 471990783
 ref_2.xxxxxxxx