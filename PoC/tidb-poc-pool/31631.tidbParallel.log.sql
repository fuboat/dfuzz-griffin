select  
  ref_0.xxxxxxxx as c0, 
  ref_0.student_id4 as c1, 
  case when ref_0.ttt &&
-- 1744893147
 subq_0.c0 then ref_0.student_id4 else ref_0.student_id4 end
     as c2
from 
  students3 as ref_0
    left join (select  
          ref_1.student_id3 as c0, 
          ref_1.student_id3 as c1, 
          (select student_id2 from students)
             as c2, 
          ref_1.student_id2 as c3
        from 
          students as ref_1
        where ((1=1)) 
          or (ref_1.student_id !=
-- 831755997
 (select ttt from students3)
              )) as subq_0
    on (ref_0.ttt !=
-- 373347640
 subq_0.c3)
where subq_0.c3 <>
-- 1221216242
 nullif(nullif(subq_0.c0,
      VALUES
-- 1961205062
(
        ref_0.ttt)),
    subq_0.c3)