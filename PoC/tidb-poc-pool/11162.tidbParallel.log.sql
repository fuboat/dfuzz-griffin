select  
  subq_0.c0 as c0, 
  70 as c1, 
  subq_0.c0 as c2
from 
  students3 as ref_0
    left join (select  
          ref_1.student_id2 as c0
        from 
          students as ref_1
        where ref_1.student_id2 &&
-- 1049783667
 ref_1.student_id3) as subq_0
    on (subq_0.c0 OR
-- 532041598
 subq_0.c0)
where (case when ref_0.ttt <
-- 614650272
 ref_0.xxxxxxxx then ref_0.ttt else ref_0.ttt end
       is NULL) 
  and (case when ref_0.xxxxxxxx LIKE
-- 985119375
 ref_0.student_id4 then VALUES
-- 1677930180
(
        ref_0.ttt) else VALUES
-- 1677930180
(
        ref_0.ttt) end
       ^
-- 169916240
 subq_0.c0)