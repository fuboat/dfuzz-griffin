select  
  subq_1.c2 as c0
from 
  (select  
        (select xxxxxxxx from students3)
           as c0, 
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                ref_2.student_id2 as c1, 
                ref_2.student_id3 as c2, 
                subq_0.c0 as c3, 
                ref_2.student_id3 as c4, 
                ref_2.student_id2 as c5
              from 
                students as ref_2
              where null &
-- 1564683797
 subq_0.c0) then 32 else 32 end
           as c1, 
        subq_0.c3 as c2, 
        subq_0.c3 as c3, 
        subq_0.c2 as c4
      from 
        (select  
              (select ttt from students3)
                 as c0, 
              ref_1.student_id3 as c1, 
              ref_1.student_id2 as c2, 
              72 as c3
            from 
              students3 as ref_0
                inner join students as ref_1
                on (ref_1.student_id2 ||
-- 249947686
 ref_1.student_id2)
            where ref_0.ttt >
-- 1623456297
 ref_0.ttt) as subq_0
      where subq_0.c0 =
-- 1840556545
 (select xxxxxxxx from students3)
          ) as subq_1
where character_length
-- 944411662
(
    subq_1.c4) MOD
-- 1820377544
 subq_1.c0