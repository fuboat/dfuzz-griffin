select  
  subq_1.c0 as c0, 
  24 as c1
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.student_id4 as c1, 
          (select student_id3 from students)
             as c2, 
          ref_0.ttt as c3, 
          ref_0.student_id4 as c4, 
          ref_0.xxxxxxxx as c5, 
          case when ref_0.xxxxxxxx MOD
-- 410409117
 ref_0.ttt then 46 else 46 end
             as c6, 
          ref_0.ttt as c7
        from 
          students3 as ref_0
        where (ref_0.student_id4 is not NULL) 
          or ((ref_0.ttt <>
-- 620145550
 ref_0.ttt) 
            or (ref_0.xxxxxxxx AND
-- 677870460
 ref_0.xxxxxxxx))) as subq_0
    right join (select  
          ref_1.student_id2 as c0
        from 
          students as ref_1
        where ((select ttt from students3)
               %
-- 1656478042
 null) 
          or ((select xxxxxxxx from students3)
               AND
-- 677870460
 (select xxxxxxxx from students3)
              )) as subq_1
    on ((1=1))
where VALUES
-- 425380177
(
    subq_0.c6) *
-- 1573363368
 subq_0.c7